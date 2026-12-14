
package com.practice.dsa.arrays;

import java.util.HashMap;

public class TwoSum {

    public int[] bruteForce(int[] nums, int target)
    {

        // Implement your brute-force logic here
        for (int i = 0; i < nums.length-1; i++)
            {
                for(int j=i+1;j<nums.length;j++)
                {
                    if (nums[i] + nums[j] == target)
                    {
                        System.out.println("The indexes are " + i + " " + j);
                        return new int[]{i,j};
                    }
                }

            }
        return new int[]{-1,-1};
    }

    public  int[] optimized(int nums[],int target)
    {
        HashMap<Integer,Integer> hp = new HashMap<>();
        for(int i=0;i<nums.length;i++)
        {
            int requiredNo = target - nums[i];
            if(hp.containsKey(requiredNo))
            {
                return  new int[]{hp.get(requiredNo),i};
            }else
            {
                hp.put(nums[i],i);
            }
        }
        return  new int[]{-1,-1};
    }

    public static void main(String[] args) {
        TwoSum ts = new TwoSum();
        int nums[]={3,4,5,6};
        int target=9;

        int result[]=ts.bruteForce(nums, target);
        System.out.println("Result: [" + result[0] + ", " + result[1] + "]");

        int res[]=ts.optimized(nums,target);
        System.out.println("Result: [" + res[0] + ", " + res[1] + "]");

    }
}
