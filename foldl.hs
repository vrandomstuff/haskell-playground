main :: IO ()
main = do
  let a = [0, 1, 2, 3, 4]

  let b = foldl (\acc x -> acc + x) 0 a

  putStrLn(show(b))
