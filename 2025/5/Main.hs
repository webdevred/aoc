{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import Data.Char
import Data.Text qualified as T
import Data.String

range :: Int -> [T.Text] -> Bool
range z [x, y] = (z >= read (T.unpack x)) && (z <= read (T.unpack y))
range _ _ = False

main :: IO ()
main = do
  content <- readFile "data.txt"
  let (ranges, ingredients) = T.breakOn "\n\n" $ fromString content
      ranges' = map (T.split (== '-')) $ T.lines ranges
      fresh = length $ filter (\a -> any (range a) ranges') . map (read . T.unpack) . filter (T.all isDigit) . T.lines $ T.strip ingredients
  print fresh
