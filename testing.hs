main :: IO ()
main = do
  input <- getContents
  let split = lines input
  print split
