# Tech docs

## Protocol Details

**BLE Configuration:**
- Service UUID: `000000fa-0000-1000-8000-00805f9b34fb`
- Write UUID: `0000fa02-0000-1000-8000-00805f9b34fb`
- Read UUID: `0000fa03-0000-1000-8000-00805f9b34fb`
- Device name prefix: `IDM-`

**Image Upload Protocol (Chunked):**
- 9-byte header + raw RGB pixel data
- 4096-byte chunks with continuation flags