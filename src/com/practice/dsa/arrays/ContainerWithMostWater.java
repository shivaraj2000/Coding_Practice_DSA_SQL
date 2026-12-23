package com.practice.dsa.arrays;

public class ContainerWithMostWater {

    public int bruteForce(int[] height)
    {
      int maxArea=0;
        for(int i=0;i<height.length;i++)
        {
            for(int j=i+1;j< height.length;j++)
            {
                int area=(j-i)*Math.min(height[i],height[j]);
                if(area>maxArea)
                    maxArea=area;
            }
        }
        return maxArea;
    }

    public int optimized(int[] height)
    {
        int maxArea=0;
        int left=0;
        int right=height.length-1;

        while(left<right)
        {
            int area=(right-left)*(Math.min(height[left],height[right]));
            if(area>maxArea)
            {
                maxArea=area;
            }
            if(height[left]<height[right])
                left++;
            else if(height[left]>height[right])
                right--;
            else
            {
                left++;
                right--;
            }
        }

        return maxArea;
    }

    public static void main(String args[])
    {
        int[] height={1, 8, 6, 2, 5, 4, 8, 3, 7};
        //int[] height={4, 2, 6, 3};

        ContainerWithMostWater c = new ContainerWithMostWater();
//        int maxArea=c.bruteForce(height);
//        System.out.println("Max Area is " + maxArea);

        int maxArea1=c.optimized(height);
        System.out.println("Max Area is " + maxArea1);
    }
}
