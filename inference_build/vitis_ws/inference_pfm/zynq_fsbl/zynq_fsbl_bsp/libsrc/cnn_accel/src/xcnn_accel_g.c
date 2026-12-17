#include "xcnn_accel.h"

XCnn_accel_Config XCnn_accel_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"xlnx,cnn-accel-1.0", /* compatible */
		0x40000000 /* reg */
	},
	 {
		 NULL
	}
};