package SPI_CONFIG_OBJ_PKG;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPI_CONFIG_OBJ extends uvm_object;
        `uvm_object_utils(SPI_CONFIG_OBJ)

        virtual SPI_if SPI_config_vif;
        uvm_active_passive_enum is_active;
        virtual SPI_golden_if SPI_GM_config_vif;

        function new (string name = "SPI_CONFIG_OBJ");
            super.new(name);
        endfunction

    endclass
endpackage
