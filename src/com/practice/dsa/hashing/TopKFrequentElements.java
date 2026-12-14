package com.practice.dsa.hashing;

import java.util.*;

class Frquency{
    int number;
    int count;

    Frquency(int number,int count)
    {
        this.number=number;
        this.count=count;
    }
}

public class TopKFrequentElements {


    public static int[]  optimized(int num[],int k)
    {
        HashMap<Integer,Integer> map = new HashMap<>();

        for(int i=0;i< num.length;i++)
        {
            map.put(num[i], map.getOrDefault(num[i], 0) + 1);
        }

        PriorityQueue<Frquency> pq= new PriorityQueue<>
                ((a,b) ->Integer.compare(b.count, a.count));
        for(Map.Entry<Integer,Integer> entry : map.entrySet())
        {
            int number= entry.getKey();
            int count = entry.getValue();
            Frquency f = new Frquency(number, count);
            pq.add(f);
        }

        int[] output = new int[k];
        for(int i=0;i<k;i++)
        {
            Frquency result = pq.poll();
            output[i] = result.number;
        }
        return output;
    }

    public static int[] bruteForce(int[] nums, int k) {
        boolean visited[] = new boolean[nums.length];
        int uniqueNo[] = new int[nums.length];
        int frequncies[] = new int[nums.length];
        int uniqueCount = 0;


        for (int i = 0; i < nums.length; i++) {
            if (!visited[i]) {
                uniqueNo[uniqueCount] = nums[i];
                visited[i] = true;
                int count = 1;
                for (int j = i + 1; j < nums.length; j++) {
                    if (nums[i] == nums[j]) {
                        count++;
                        visited[j] = true;
                    }
                }
                frequncies[uniqueCount] = count;
                uniqueCount++;
            }
        }

        int[] output = new int[k];
        for (int i = 0; i < k; i++)
        {
            int maxIndex=0;
            for(int j=1;j<uniqueCount;j++)
            {
                if(frequncies[j]>frequncies[maxIndex])
                {
                    maxIndex=j;
                }
            }
            output[i]=uniqueNo[maxIndex];
            frequncies[maxIndex]=-1;
        }


        return output;
    }


    public static void main(String[] args)
    {
        int[] nums = {1, 1, 2, 2, 2, 3, 3, 3, 3};
        int k=2;

        TopKFrequentElements tk = new TopKFrequentElements();
        int[] res=tk.bruteForce(nums,k);
        System.out.println("Top K Frequent elements are " + res[0] + " " + res[1]);

        int[] result = tk.optimized(nums,k);
        System.out.println("Top K Frequent elements are " + result[0] + " " + result[1]);
    }
}
