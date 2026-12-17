package com.practice.dsa.arrays;

import java.util.HashSet;

public class LongestConsecutiveSequence {

    public static int bruteForce(int[] a)
    {
        int maxCount=0;
        for(int i=0;i< a.length;i++)
        {
            int count=1;
            int nextElement=a[i]+1;
            for(int j=0;j<a.length;j++)
            {
                if(nextElement==a[j])
                {
                    count++;
                    nextElement++;
                    j=-1;
                }
            }
            if(count>maxCount)
                maxCount=count;
        }
        return maxCount;
    }

    public static int optimized(int[] nums)
    {

        if (nums.length==0)
        {
            return 0;
        }
        HashSet<Integer> set = new HashSet<>();
        for(int num:nums)
        {
            set.add(num);
        }
        int maxCount=0;

        for(int num: set)
        {
            if(!set.contains(num-1))
            {
                int currentNum=num;
                int count=1;

                while(set.contains(currentNum+1))
                {
                    currentNum++;
                    count++;
                }

                maxCount=Math.max(maxCount,count);
            }
        }

        return  maxCount;
    }

    public static void main(String[] args)
    {
        LongestConsecutiveSequence l = new LongestConsecutiveSequence();

        int[] a={5,2,3,1,6,4,8};
        //int num= l.bruteForce(a);
        //System.out.println("Max Sequnce Count is " + num);

        int res= l.optimized(a);
        System.out.println("Max Sequnce Count is " + res);



    }
}
