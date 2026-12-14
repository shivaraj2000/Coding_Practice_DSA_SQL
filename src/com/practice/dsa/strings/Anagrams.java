
package com.practice.dsa.strings;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;

public class Anagrams {

    public static List<List<String>> bruteForce(String[] words)
    {

        // Implement your brute-force logic here
        List<List<String>> res = new ArrayList<>();
        boolean[] visited = new boolean[words.length];

        for (int i = 0; i < words.length; i++)
        {
            if(!(visited[i]==true))
            {
                String word = words[i];
                char[] characters = word.toCharArray();
                Arrays.sort(characters);
                String sortedFirstWord = new String(characters);

                List<String> currentGroup = new ArrayList<>();
                currentGroup.add(word);
                visited[i]=true;

                for (int j = i + 1; j < words.length; j++) {
                    String secondWord = words[j];
                    char[] secondChar = secondWord.toCharArray();
                    Arrays.sort(secondChar);
                    String sortedSecondWord = new String(secondChar);

                    if (sortedFirstWord.equals(sortedSecondWord)) {
                        currentGroup.add(secondWord);
                        visited[j]=true;
                    }
                }
                res.add(currentGroup);
            }
        }
        return res;
    }


    public List<List<String>> optimized(String[] words)
    {
        List<List<String>> res = new ArrayList<>();

        HashMap<String,List<String>> map = new HashMap<>();
        for(int i=0;i<words.length;i++)
        {
            String originalWord= words[i];
            char[] charcters = originalWord.toCharArray();
            Arrays.sort(charcters);
            String sortedWord = new String(charcters);

            if(map.containsKey(sortedWord))
            {
                map.get(sortedWord).add(originalWord);
            }else {
                List<String> group = new ArrayList<>();
                group.add(originalWord);
                map.put(sortedWord,group);
            }
        }
        res.addAll(map.values());

        return res;
    }

    public static void main(String[] args) {
        Anagrams ts = new Anagrams();
        String[] words = {
                "eat", "tea", "tan", "ate", "nat", "bat"
        };

        List<List<String>> result =ts.bruteForce(words);
        System.out.println(result);

        List<List<String>> res= ts.optimized(words);
        System.out.println(res);
    }
}
