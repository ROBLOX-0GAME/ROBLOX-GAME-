local Metrics=require(script.Parent.Parent.Services.Metrics)
return function(t)
	t.test("Objetivos múltiples sin duplicados al replicar o reconectar",function()
		local seen={}
		local s={nextStep=2}
		for _,n in {2,4,4,6,7} do
			Metrics.steps(s,n,function(i) table.insert(seen,i) end)
		end
		t.eq(table.concat(seen,","),"2,3,4,5","solo avances")
	end)
end
