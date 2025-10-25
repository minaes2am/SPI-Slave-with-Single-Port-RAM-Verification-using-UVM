package shared_pkg;
parameter IDLE      = 3'b000;
parameter WRITE     = 3'b001;
parameter CHK_CMD   = 3'b010;
parameter READ_ADD  = 3'b011;
parameter READ_DATA = 3'b100;
bit[5:0] count; 
int limit;
logic [10:0] keep_arr;
bit is_read;
bit have_address_to_read;
typedef enum {UVM_PASSIVE = 0, UVM_ACTIVE = 1} uvm_active_passive_enum;
int cycle_count = 0;
endpackage