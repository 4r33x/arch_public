set A $(math "$argv*0.01")
busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Brightness d $A