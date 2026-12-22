package com.practice.dsa.arrays;

public class TwoSumII_InputArrayIsSorted {

    public static int[] bruteForce(int[] num,int target)
    {
        for(int i=0;i<num.length;i++)
        {
            for(int j=i+1;j< num.length;j++)
            {
                if(num[i]+num[j]==target)
                {
                    return new int[]{i+1,j+1};
                }
            }
        }
        return new int[]{-1,-1};
    }

    public static int[] optimized(int[] num,int target)
    {
        int left=0;
        int right=num.length-1;

        while(left<right)
        {
            int sum=num[left]+num[right];
            if(sum==target)
            {
                return new int[]{left+1,right+1};
            }
            else if(sum>target)
            {
                right--;
            }else {
                left++;
            }
        }
        return  new int[]{-1,-1};
    }

    public static void main (String[] args)
    {
        int[] numbers = {2, 7, 11, 15};
        int  target = 9;

        TwoSumII_InputArrayIsSorted t =  new TwoSumII_InputArrayIsSorted();
        //int[] res=t.bruteForce(numbers,target);
        //System.out.println(res[0] + " " + res[1]);

        int[] res1=t.optimized(numbers,target);
        System.out.println(res1[0] + " " + res1[1]);

    }
}
