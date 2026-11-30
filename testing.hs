split s deli =  cons (case break (== deli) s of
                         (l, s') -> (l, case s' of
                                          []      -> []
                                            _:s''   -> split s'' deli))
  where
    cons ~(h, t)        =  h : t
  
main :: IO ()
main = do
  input <- getContents
  let split = lines input
  print split
