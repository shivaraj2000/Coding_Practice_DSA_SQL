package com.practice.dsa.strings;

public class ValidPalindrome_Sentence {

    public static boolean bruteForce(String input)
    {
        String cleaned=input.replaceAll("[^a-zA-Z0-9]","");
        String newCleaned=cleaned.toLowerCase();
        int left=0;
        int right=newCleaned.length()-1;

        for(int i=0;i<newCleaned.length()/2;i++)
        {
            if(newCleaned.charAt(left)==newCleaned.charAt(right))
            {
                left++;
                right--;
            }else
            {
                return  false;
            }

        }
        return  true;
    }

    public static boolean optimized(String input)
    {
        int left=0;
        int right=input.length()-1;

        while(left<right) {
            if (!Character.isLetterOrDigit(input.charAt(left)))
                left++;
            else if (!Character.isLetterOrDigit(input.charAt(right)))
                right--;
            else if (Character.toLowerCase(input.charAt(left)) == Character.toLowerCase(input.charAt(right)))
            {
                left++;
                right--;
            }else
            {
                return false;
            }
        }
        return true;
    }

    public  static  void main(String[] args)
    {
        String input = "A man, a plan, a canal: Panama";
        ValidPalindrome_Sentence v = new ValidPalindrome_Sentence();

        //boolean res = v.bruteForce(input);
        //System.out.println("The given sentence is " + (res? "Palindrome":"Not Palindrome"));

        boolean res1 = v.optimized(input);
        System.out.println("The given sentence is " + (res1? "Palindrome":"Not Palindrome"));
    }
}
