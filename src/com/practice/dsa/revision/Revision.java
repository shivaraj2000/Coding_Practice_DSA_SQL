package com.practice.dsa.revision;

import java.util.*;

public class Revision {

    static class Frequnecy
    {
        int number;
        int count;

        Frequnecy(int number,int count)
        {
            this.number=number;
            this.count=count;
        }
    }

    public  static  void twoSumBruteForce()
    {
        int nums[]={3,4,5,6};
        int target=9;

        for(int i=0;i< nums.length-1;i++)
        {
            for(int j=i+1;j< nums.length;j++)
            {
                if(nums[i] + nums[j] ==target )
                    System.out.println("Index Found at " + i + " " + j);
            }
        }
    }

    public  static  void twoSumOptimized()
    {
        int nums[]={3,4,5,6};
        int target=9;

        HashMap<Integer,Integer> map = new HashMap<>();

        for(int i=0;i< nums.length;i++)
        {
            int n = target-nums[i];

            if(map.containsKey(n))
            {
                System.out.println("Index Found at " + map.get(n) + " " + i);
            }else
            {
                map.put(nums[i],i);
            }
        }
    }

    public  static  void anagaramBruteForce()
    {
        String[] words = {
                "eat", "tea", "tan", "ate", "nat", "bat"
        };
        boolean[] visited=new boolean[words.length];
        List<List<String>> res= new ArrayList<>();;

        for(int i=0;i<words.length;i++)
        {
            if(visited[i]!=true) {
            String originalWord=words[i];
            char[] charcter=originalWord.toCharArray();
            Arrays.sort(charcter);
            String sortedWord= new String(charcter);
            visited[i]=true;

            List<String> currentGrp = new ArrayList<>();
            currentGrp.add(originalWord);

                for (int j = i + 1; j < words.length; j++) {
                    String jthOriginal = words[j];
                    char[] jthChar = jthOriginal.toCharArray();
                    Arrays.sort(jthChar);
                    String jthConverted = new String(jthChar);

                    if (sortedWord.equals(jthConverted)) {
                        visited[j] = true;
                        currentGrp.add(jthOriginal);
                    }
                }
                res.add(currentGrp);
            }

        }
        System.out.println(res);
    }

    public  static void anagramOptimized()
    {
        String[] words = {
                "eat", "tea", "tan", "ate", "nat", "bat"
        };
        HashMap<String, List<String>> map = new HashMap<>();
        List<List<String>> res = new ArrayList<>();

        for(int i=0;i< words.length;i++)
        {
             String originalWord = words[i];
             char[] chars= originalWord.toCharArray();
             Arrays.sort(chars);
             String sortedWord = new String(chars);

             if(map.containsKey(sortedWord))
             {
               map.get(sortedWord).add(originalWord);
             }else {
                 List<String> temp = new ArrayList<>();
                 temp.add(originalWord);
                 map.put(sortedWord,temp);
             }
        }
        res.addAll(map.values());
        System.out.println(res);
    }

    public  static  void topKFrequentBruteForce()
    {
        int[] nums = {1, 1, 2, 2, 2, 3, 3, 3, 3};
        int k=2;
        boolean[]visited = new boolean[nums.length];
        int[] originalNo= new int[nums.length];
        int[] freq = new int[nums.length];
        int uniqCount=0;

        for(int i=0;i< nums.length;i++) {
            if (visited[i] != true) {
                visited[i] = true;
                int count = 1;
                originalNo[uniqCount] = nums[i];
                for (int j = i + 1; j < nums.length; j++) {
                    if (nums[i] == nums[j]) {
                        visited[j] = true;
                        count++;
                    }
                }
                freq[uniqCount] = count;
                uniqCount++;
            }
        }

        int[] output = new int[k];
        for(int i=0;i<k;i++)
        {
            int maxIndex=0;
            for(int j=1;j< uniqCount;j++ )
            {
                if(freq[j]>freq[maxIndex])
                {
                    maxIndex=j;
                }
            }
            output[i]=originalNo[maxIndex];
            freq[maxIndex]=-1;
        }
        System.out.println(output[0] + " " + output[1]);
    }


    public  static  void topKFrequentOptimized()
    {
        int[] nums = {1, 1, 2, 2, 2, 3, 3, 3, 3};
        int k=2;

        HashMap<Integer,Integer> map = new HashMap<>();

        for(int i=0;i<nums.length;i++)
        {
            map.put(nums[i], map.getOrDefault(nums[i],0)+1);
        }

        PriorityQueue<Frequnecy> pq = new PriorityQueue<>
                ((a,b) ->Integer.compare(b.count,a.count));

        for(Map.Entry<Integer,Integer> entry : map.entrySet())
        {
            int number=entry.getKey();
            int count=entry.getValue();
            Frequnecy f = new Frequnecy(number,count);
            pq.add(f);
        }

        int[] output = new int[k];
        for(int i=0;i<k;i++)
        {
            Frequnecy result= pq.poll();
            output[i]= result.number;
        }
        System.out.println(output[0] + " " + output[1]);
    }

    public  static  void ProductOfArrayBruteForce()
    {
        int[] nums = {1,2,3,4};
        int[] output = new int[nums.length];

        for(int i=0;i< nums.length;i++)
        {
            int multiply=1;
            for(int j=0;j< nums.length;j++)
            {
                if(i!=j)
                {
                    multiply=multiply*nums[j];
                }
            }
            output[i]=multiply;
        }

        for(int i=0;i< output.length;i++)
        {
            System.out.print(output[i] + " ");
        }
    }

    public  static  void ProductOfArrayOptimized()
    {
        int[] nums = {1,2,3,4};
        int[] output = new int[nums.length];

        int prefix =1;
        for(int i=0;i< nums.length;i++)
        {
            output[i]=prefix;
            prefix=prefix*nums[i];
        }

        int suffix=1;
        for(int i= nums.length-1;i>=0;i--)
        {
            output[i]=suffix*output[i];
            suffix=suffix*nums[i];
        }

        for(int i=0;i< output.length;i++)
        {
            System.out.print(output[i] + " ");
        }
    }

    public static void validPalindromeBruteforce()
    {
        String input = "A man, a plan, a canal: Panama";
        String cleaned=input.replaceAll("[^a-zA-Z0-9]","");
        String finalCleanded=cleaned.toLowerCase();
        int left=0;
        int right=finalCleanded.length()-1;
        int falg=1;
        for(int i=0;i<finalCleanded.length()/2;i++)
        {
            if(finalCleanded.charAt(left)==finalCleanded.charAt(right))
            {
              left++;
              right--;
            }else
            {
                falg=-1;
            }
        }
        if(falg==1)
            System.out.println("palindrome");
        else
            System.out.println("Not palindrome");

    }

    public static void validPalindromeOptimized()
    {
        String input = "A man, a plan,a a canal: Panama";
        int left=0;
        int right=input.length()-1;
        int falg=1;

        while(left<right)
        {
            if(!Character.isLetterOrDigit(input.charAt(left)))
                left++;
            else if(!Character.isLetterOrDigit(input.charAt(right)))
                right--;
            else if(Character.toLowerCase(input.charAt(left))==Character.toLowerCase(input.charAt(right)))
            {
                left++;
                right--;
            }
            else
            {
                falg=-1;
                break;
            }

        }
        if(falg==1)
            System.out.println("palindrome");
        else
            System.out.println("Not palindrome");

    }


    public static void main(String[] args)
    {
        Revision r= new Revision();
        //r.twoSumBruteForce();
        //r.twoSumOptimized();

        //r.anagaramBruteForce();
        //r.anagramOptimized();

        //r.topKFrequentBruteForce();
        //r.topKFrequentOptimized();

        //r.ProductOfArrayBruteForce();
        //r.ProductOfArrayOptimized();

        //r.validPalindromeBruteforce();
        r.validPalindromeOptimized();
    }
}
