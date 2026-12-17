#include "xsnn_accel.h"

XSnn_accel_Config XSnn_accel_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,snn-accel-1.0", /* compatible */
		0x40010000 /* reg */
	},
	 {
		 NULL
	}
};