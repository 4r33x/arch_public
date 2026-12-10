set A $(math "$argv * 100")
busctl --user set-property rs.wl-gammarelay / rs.wl.gammarelay Temperature q $A