#include <stdarg.h>

#include "custom_addons.h"

#include <ti/sysbios/knl/Task.h>
#include <ti/sysbios/knl/Clock.h>
#include <ti/display/Display.h>
#include "ti_drivers_config.h"

#define DU_TASK_PRIORITY      1

#ifndef DU_TASK_STACK_SIZE
#define DU_TASK_STACK_SIZE    1024
#endif

#define DATA_UART_BAUDRATE    921600U

Task_Struct duTask;
#if defined __TI_COMPILER_VERSION__
#pragma DATA_ALIGN(duTaskStack, 8)
#else
#pragma data_alignment=8
#endif

uint8_t duTaskStack[DU_TASK_STACK_SIZE];

extern Display_Handle dispHandle;

static void DataUart2_hexDump(const uint8_t *data, size_t length)
{
    static const char hex[] = "0123456789ABCDEF";
    static uint8_t previousEnd = 21;
    uint8_t row = 21;
    char line[16 * 3];

    if (dispHandle == NULL)
    {
        return;
    }

    for (size_t offset = 0; offset < length; offset += 16)
    {
        size_t pos = 0;
        for (size_t i = 0; i < 16 && offset + i < length; ++i)
        {
            uint8_t byte = data[offset + i];
            if (i != 0)
            {
                line[pos++] = ' ';
            }
            line[pos++] = hex[byte >> 4];
            line[pos++] = hex[byte & 0x0F];
        }
        line[pos] = '\0';
        Display_printf(dispHandle, row, 0, "%s", line);
        ++row;
    }

    if (row < previousEnd)
    {
        Display_clearLines(dispHandle, row, previousEnd - 1);
    }
    previousEnd = row;
}

UART2_Handle DataUart2_open(void)
{
    UART2_Params duParams;
    
    UART2_Params_init(&duParams);

    duParams.baudRate  = DATA_UART_BAUDRATE;

    return UART2_open(DATA_UART, &duParams);
}

int_fast16_t DataUart2_read(UART2_Handle handle, void *buffer, size_t size, size_t *bytesRead) {
    return UART2_read(handle, buffer, size, bytesRead);
}

void DataUart2_createTask(void) {
    Task_Params taskParams;
    
    // Configure task
    Task_Params_init(&taskParams);
    taskParams.stack = duTaskStack;
    taskParams.stackSize = DU_TASK_STACK_SIZE;
    taskParams.priority = DU_TASK_PRIORITY;
    
    Task_construct(&duTask, DataUart2_recvFxn, &taskParams, NULL);
}

void DataUart2_recvFxn(uintptr_t a0, uintptr_t a1) {
    static uint8_t rxBuffer[512];
    UART2_Handle dataUart = DataUart2_open();
    const uint32_t logInterval = 250000U / Clock_tickPeriod;
    uint32_t lastLog = 0;
    bool firstRead = true;

    if (dataUart == NULL)
    {
        DataUart2_DispDebug("DATA UART OPEN FAILED");
        return;
    }
    DataUart2_DispDebug("DATA UART OPENED");
    for (;;) {
        size_t bytesRead = 0;
        int_fast16_t status = DataUart2_read(dataUart, rxBuffer, sizeof(rxBuffer), &bytesRead);
        uint32_t now = Clock_getTicks();

        // Limit blocking UART0 output while UART1 is receiving at 921600 baud.
        if (firstRead || now - lastLog >= logInterval)
        {
            DataUart2_DispDebug("UART RX: %u bytes, status: %d", (unsigned int)bytesRead, (int)status);
            DataUart2_hexDump(rxBuffer, bytesRead);
            lastLog = now;
            firstRead = false;
        }
        if (status != UART2_STATUS_SUCCESS)
        {
            Task_sleep(10);
        }
    }
}

void DataUart2_DispDebug(const char *format, ...) {
    if (dispHandle != NULL)
    {
        va_list args;
        va_start(args, format);
        Display_vprintf(dispHandle, 20, 0, format, args);
        va_end(args);
    }
}
