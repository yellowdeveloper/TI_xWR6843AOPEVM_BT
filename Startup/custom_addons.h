#ifndef CUST_ADDON_H
#define CUST_ADDON_H

#include <stdint.h>
#include <ti/drivers/UART2.h>

UART2_Handle DataUart2_open(void);
int_fast16_t DataUart2_read(UART2_Handle handle, void *buffer, size_t size, size_t *bytesRead);
void DataUart2_createTask(void);
void DataUart2_recvFxn(uintptr_t a0, uintptr_t a1);
void DataUart2_DispDebug(const char *format, ...);
    
#endif /*CUST_ADDON*/
