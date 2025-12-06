package RAM_CONFIG_OBJ_PKG;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class RAM_CONFIG_OBJ extends uvm_object;
        `uvm_object_utils(RAM_CONFIG_OBJ)

        virtual RAM_if RAM_config_vif;
        uvm_active_passive_enum is_active;
        virtual RAM_golden_if RAM_GM_config_vif;

        function new (string name = "RAM_CONFIG_OBJ");
            super.new(name);
        endfunction

    endclass
endpackage
