function hanoi(source, target, mid, layers)
   if layers == 1 then
      print(("move %s to %s."):format(source, target))
   else
      hanoi(source, mid, target, layers - 1)
      print(("move %s to %s."):format(source, target))
      hanoi(mid, target, source, layers - 1)
   end
end

hanoi("A", "C", "B", 5)
