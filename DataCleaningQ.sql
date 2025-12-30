SELECT * FROM layoffs;

-- 1 Remove Duplicates
-- 2 Standardize the Data
-- 3 Null values or blank values
-- 4 Remove Any columns
#####################-- 1 Remove Duplicates######################
CREATE TABLE back_up 
LIKE layoffs;

INSERT  back_up 
SELECT *
FROM layoffs;
 
SELECT *
FROM back_up;

WITH duplicates AS(
	SELECT * ,
    ROW_NUMBER() OVER(PARTITION	BY company,location,industry,total_laid_off,percentage_laid_off,
    `date`,stage,country,funds_raised_millions) AS num_row 
    FROM layoffs
    
) 
SELECT * FROM duplicates 
WHERE num_row > 1;


CREATE TABLE `layoffs_2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `num_row` INT 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

	INSERT INTO layoffs_2	
	SELECT * ,
    ROW_NUMBER() OVER(PARTITION	BY company,location,industry,total_laid_off,percentage_laid_off,
    `date`,stage,country,funds_raised_millions) AS num_row 
    FROM layoffs;
    
    SELECT * from layoffs_2
    WHERE num_row >1;
    
    SET SQL_SAFE_UPDATES = 0;
    
    DELETE 
    FROM layoffs_2 
    WHERE num_row >1;
    
    SET SQL_SAFE_UPDATES = 1;
    

########################################

##################-- 2 Standardize the Data

	SELECT * FROM layoffs_2;
    
	SELECT company , trim(company) FROM layoffs_2;
    UPDATE layoffs_2 
    SET company = trim(company);
    ###############
	SELECT  industry 
    FROM layoffs_2
    WHERE industry LIKE 'Cryp%';
    
    
    UPDATE layoffs_2 
	SET industry ='Crypto Currency'
    WHERE industry LIKE 'Cryp%';
    ###############
    
	SELECT trimecountry FROM layoffs_2
    WHERE country LIKE 'United States';
    
    UPDATE layoffs_2 
    SET country = trim(TRAILING '.' FROM country)
    WHERE country LIKE 'Unitedated States%';

   ####time series###
   
   SELECT `date`,
   str_to_date(`date`, '%m/%d/%Y')
   FROM layoffs_2;
   
   UPDATE layoffs_2 
    SET `date` =str_to_date(`date`, '%m/%d/%Y');
    
  ALTER TABLE layoffs_2	
  MODIFY column `date` DATE ;
  
  ########################-- 3 Null values or blank values
	SELECT *
    FROM layoffs_2;
    
    SELECT *
    FROM layoffs_2
    WHERE  industry IS NULL;
  
	SELECT *
    FROM layoffs_2
    WHERE company LIKE 'Bally%';
  
	UPDATE layoffs_2 
    SET industry = NULL
    WHERE industry = '';
  
  	SELECT *
    FROM layoffs_2 t1
    JOIN layoffs_2 t2
		ON t1.company=t2.company
		AND t1.location=t2.location	
    WHERE t1.industry IS NULL 
    AND t2.industry IS NOT NULL
    ;

	UPDATE layoffs_2 t1
    JOIN layoffs_2 t2
		ON t1.company=t2.company
		AND t1.location=t2.location
   SET t1.industry =t2.industry
   WHERE t1.industry IS NULL 
    AND t2.industry IS NOT NULL
    ;
   
        #######
        SELECT *
        FROM layoffs_2;
        
        SELECT *
        FROM layoffs_2
        WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;
        
        DELETE 
        FROM layoffs_2
        WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;

    ####################-- 4 Remove Any columns
    
    SELECT *
	FROM layoffs_2;
        
	ALTER TABLE layoffs_2 
	DROP COLUMN num_row;
    
    
    

   
    

     

     
     

    
    
    
    
    
