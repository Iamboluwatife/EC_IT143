/*
*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s2_ba.sql
PURPOSE: Step 2 - Document current state and next step for update auditing.
*****************************************************************************************************************
*/

-- Current state: A DEFAULT constraint only runs on INSERT, not on UPDATE.
-- Next step: Add audit columns (LastModifiedDate and LastModifiedBy) and build an AFTER UPDATE trigger.
