{-# LANGUAGE ImportQualifiedPost #-}

module Main (main) where

import Data.Functor.Sum
import Data.List qualified as L
import Data.Text qualified as T
import Text.Read

isNotAIdAtall :: Int -> Bool
isNotAIdAtall productId = L.isPrefixOf "0" $ show productId

isInvalidId :: Int -> Bool
isInvalidId productId =
  let str = show productId
      idLength = length str
      half = div idLength 2
      (firstHalf, secondHalf) = splitAt half str
   in firstHalf == secondHalf

main = do
  content <- readFile "data.txt"
  let ranges :: [[Int]]
      ranges =
        [ [lower' .. higher']
        | range <- T.split (== ',') (T.pack content)
        , [lower, higher] <- [T.split (== '-') range]
        , Just lower' <- [readMaybe $ T.unpack lower]
        , Just higher' <- [readMaybe $ T.unpack higher]
        ]
      filteredRanges =
        sum (map (sum . filter (liftA2 (&&) (not . isNotAIdAtall) isInvalidId)) ranges)
  print filteredRanges

-- 16793817782
