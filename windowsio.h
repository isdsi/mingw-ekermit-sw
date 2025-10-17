/*
 * windowsio.h - additional function for porting to MinGW32 (Windows) 
 *
 * Copyright (C) 2025 isdsi
 * All rights reserved.
 *
 * This software is distributed under the terms of the original C-Kermit license.
 */

/* Unix platform.h for EK */

#include <stdio.h>
#include <sys/stat.h>

#ifndef IBUFLEN
#define IBUFLEN 4096 /* File input buffer size */
#endif               /* IBUFLEN */

#ifndef OBUFLEN
#define OBUFLEN 8192 /* File output buffer size */
#endif               /* OBUFLEN */
