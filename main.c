#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>

extern char _end; 
static char *heap_ptr = &_end;

// _sbrk
void *_sbrk(ptrdiff_t incr) {
    char *prev_heap_ptr = heap_ptr;
    heap_ptr += incr;
    return (void *)prev_heap_ptr;
}

int main(void){
    uint8_t *test = NULL;

    test = (uint8_t*)malloc( sizeof(uint8_t) * 16 );
    *(test) = 0x66;

    free(test);

    return 0;
}