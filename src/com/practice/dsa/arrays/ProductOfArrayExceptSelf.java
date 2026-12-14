package com.practice.dsa.arrays;

public class ProductOfArrayExceptSelf {

    public   static int[]   bruteForce(int[] nums)
    {
        int[] output= new int[nums.length];
        for(int i=0;i<nums.length;i++)
        {
            int multiply = 1;
            for(int j=0;j< nums.length;j++)
            {
               if(i==j)
               {
                    continue;
               }else
               {
                   multiply = multiply*nums[j];
               }
            }
            output[i]=multiply;
        }
        return output;
    }

    public static int[]  optimized(int[] nums)
    {
        int output[]= new int[nums.length];
        int prefix=1;
        for(int i=0;i< nums.length;i++)
        {
            output[i]=prefix;
            prefix=prefix*nums[i];
        }

        int suffix=1;
        for(int i= nums.length-1;i>=0;i--)
        {
            output[i]=output[i]*suffix;
            suffix=suffix*nums[i];
        }
        return output;
    }

    public static void main(String[] args)
    {
        int[] nums = {1,2,3,4};

        ProductOfArrayExceptSelf p = new ProductOfArrayExceptSelf();
        int[] res = p.bruteForce(nums);

        for(int i=0;i< res.length;i++)
        {
            System.out.print(res[i] + " ");
        }

        int[] res1 = p.optimized(nums);
        for(int i=0;i< res1.length;i++)
        {
            System.out.print(res1[i] + " ");
        }

    }
}
