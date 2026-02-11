# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "ScreenX" -parent ${Page_0}
  ipgui::add_param $IPINST -name "ScreenY" -parent ${Page_0}


}

proc update_PARAM_VALUE.ScreenX { PARAM_VALUE.ScreenX } {
	# Procedure called to update ScreenX when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.ScreenX { PARAM_VALUE.ScreenX } {
	# Procedure called to validate ScreenX
	return true
}

proc update_PARAM_VALUE.ScreenY { PARAM_VALUE.ScreenY } {
	# Procedure called to update ScreenY when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.ScreenY { PARAM_VALUE.ScreenY } {
	# Procedure called to validate ScreenY
	return true
}


proc update_MODELPARAM_VALUE.ScreenX { MODELPARAM_VALUE.ScreenX PARAM_VALUE.ScreenX } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.ScreenX}] ${MODELPARAM_VALUE.ScreenX}
}

proc update_MODELPARAM_VALUE.ScreenY { MODELPARAM_VALUE.ScreenY PARAM_VALUE.ScreenY } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.ScreenY}] ${MODELPARAM_VALUE.ScreenY}
}

