package com.practice.dsa.strings;

import java.util.Arrays;
import java.util.HashMap;

public class Anagram_TwoStrings {

    public static boolean bruteForce(String s, String t)
    {
        if (s.length() != t.length()) {
            return false;
        }

        char[] ch = s.toLowerCase().toCharArray();
        Arrays.sort(ch);
        String s1=new String(ch);

        char[]ch1=t.toLowerCase().toCharArray();
        Arrays.sort(ch1);
        String t1=new String(ch1);

        return (s1.equals(t1));

    }

    public static boolean optimized(String s, String t)
    {
        if(s.length()!=t.length())
            return false;

        char[] s1= s.toLowerCase().toCharArray();
        char[] t1=t.toLowerCase().toCharArray();

        HashMap<Character,Integer> map1 = new HashMap<>();
        for(int i=0;i<s1.length;i++)
        {
            map1.put(s1[i], map1.getOrDefault(s1[i],0)+1);
        }

        HashMap<Character,Integer> map2 = new HashMap<>();
        for(int i=0;i<t1.length;i++)
        {
            map2.put(t1[i], map2.getOrDefault(t1[i],0)+1);
        }

        return (map1.equals(map2));
    }

    public static boolean optimizedOneMap(String s,String t)
    {
        if (s.length() != t.length()) {
            return false;
        }

        char[] s1=s.toLowerCase().toCharArray();
        char[] t1=t.toLowerCase().toCharArray();

        HashMap<Character,Integer> map = new HashMap<>();
        for(int i=0;i<s1.length;i++)
        {
            map.put(s1[i],map.getOrDefault(s1[i],0)+1);
        }


        for(int i=0;i< t1.length;i++)
        {
            if(!map.containsKey(t1[i]))
                return false;
            else
            {
                map.put(t1[i], map.getOrDefault(t1[i],0)-1);
            }
        }

        for(int val:map.values())
        {
            if(val!=0)
                return false;
        }

        return true;
    }
        public static void main(String[] args)
        {
            Anagram_TwoStrings at = new Anagram_TwoStrings();

            String s="aabbc";
            String t = "bacab";
//          boolean res=at.bruteForce(s,t);
//          System.out.println("The given two strings are " + (res?"anagarms":"Not anagram"));

            /*boolean res1= at.optimized(s,t);
            System.out.println("The given two strings are " + (res1?"anagarms":"Not anagram"));*/

            boolean res2= at.optimizedOneMap(s,t);
            System.out.println("The given two strings are " + (res2?"anagarms":"Not anagram"));
        }
}
