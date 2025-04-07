/// <summary>
/// Codeunit BET FN Lib. ERM (ID 5079220).
/// </summary>
codeunit 5079220 "BET FN Lib. ERM"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#34140 - Replaced by Fashion Demo Data app.';
    ObsoleteTag = '24.5';

    var
        LibraryUtility: Codeunit "BET FN Lib. Utility";
        SearchPostingType: Option All,Sales,Purchase;

    /// <summary>
    /// CreateGLAccount.
    /// </summary>
    /// <param name="GLAccount">VAR Record "G/L Account".</param>
    procedure CreateGLAccount(var GLAccount: Record "G/L Account")
    begin
        GLAccount.Init();
        // Prefix a number to fix errors for local build.
        GLAccount.Validate(
          "No.",
          PadStr(
            '1' + LibraryUtility.GenerateRandomCode(GLAccount.FieldNo("No."), Database::"G/L Account"), MaxStrLen(GLAccount."No."), '0'));
        GLAccount.Validate(Name, GLAccount."No.");  // Enter No. as Name because value is not important.
        GLAccount.Insert(true);
    end;

    //Dependencies of BETFNLibInventory.Codeunit.al
    /// <summary>
    /// FindGeneralPostingSetupInvtFull.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure FindGeneralPostingSetupInvtFull(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        GeneralPostingSetup.SetFilter("Gen. Bus. Posting Group", '<>%1', '');
        GeneralPostingSetup.SetFilter("Gen. Prod. Posting Group", '<>%1', '');
        if SearchPostingType <> SearchPostingType::Purchase then begin
            GeneralPostingSetup.SetFilter("Sales Account", '<>%1', '');
            GeneralPostingSetup.SetFilter("Sales Credit Memo Account", '<>%1', '');
            GeneralPostingSetup.SetFilter("Sales Prepayments Account", '<>%1', '');
        end;
        if SearchPostingType <> SearchPostingType::Sales then begin
            GeneralPostingSetup.SetFilter("Purch. Account", '<>%1', '');
            GeneralPostingSetup.SetFilter("Purch. Credit Memo Account", '<>%1', '');
            GeneralPostingSetup.SetFilter("Purch. Prepayments Account", '<>%1', '');
        end;
        GeneralPostingSetup.SetFilter("COGS Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("COGS Account (Interim)", '<>''''');
        GeneralPostingSetup.SetFilter("Inventory Adjmt. Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("Direct Cost Applied Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("Overhead Applied Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("Purchase Variance Account", '<>%1', '');
        if not GeneralPostingSetup.FindFirst() then begin
            GeneralPostingSetup.SetRange("Sales Prepayments Account");
            GeneralPostingSetup.SetRange("Purch. Prepayments Account");
            if GeneralPostingSetup.FindFirst() then begin
                SetGeneralPostingSetupPrepAccounts(GeneralPostingSetup);
                GeneralPostingSetup.Modify(true);
            end else begin
                GeneralPostingSetup.SetRange("COGS Account (Interim)");
                GeneralPostingSetup.SetRange("Direct Cost Applied Account");
                GeneralPostingSetup.SetRange("Overhead Applied Account");
                GeneralPostingSetup.SetRange("Purchase Variance Account");
                if GeneralPostingSetup.FindFirst() then begin
                    SetGeneralPostingSetupInvtAccounts(GeneralPostingSetup);
                    SetGeneralPostingSetupMfgAccounts(GeneralPostingSetup);
                    SetGeneralPostingSetupPrepAccounts(GeneralPostingSetup);
                    GeneralPostingSetup.Modify(true);
                end else begin
                    GeneralPostingSetup.SetRange("Purch. Account");
                    GeneralPostingSetup.SetRange("Purch. Credit Memo Account");
                    if GeneralPostingSetup.FindFirst() then begin
                        SetGeneralPostingSetupInvtAccounts(GeneralPostingSetup);
                        SetGeneralPostingSetupMfgAccounts(GeneralPostingSetup);
                        SetGeneralPostingSetupPrepAccounts(GeneralPostingSetup);
                        SetGeneralPostingSetupPurchAccounts(GeneralPostingSetup);
                        GeneralPostingSetup.Modify(true);
                    end else
                        FindGeneralPostingSetupInvtBase(GeneralPostingSetup);
                end;
            end;
        end;
    end;

    /// <summary>
    /// SetGeneralPostingSetupInvtAccounts.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure SetGeneralPostingSetupInvtAccounts(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        if GeneralPostingSetup."COGS Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."COGS Account", CreateGLAccountNo());
        if GeneralPostingSetup."COGS Account (Interim)" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."COGS Account (Interim)", CreateGLAccountNo());
        if GeneralPostingSetup."Inventory Adjmt. Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Inventory Adjmt. Account", CreateGLAccountNo());
        // if GeneralPostingSetup."Invt. Accrual Acc. (Interim)" = '' then
        //     GeneralPostingSetup.Validate(GeneralPostingSetup."Invt. Accrual Acc. (Interim)", CreateGLAccountNo);

    end;

    /// <summary>
    /// SetGeneralPostingSetupMfgAccounts.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure SetGeneralPostingSetupMfgAccounts(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        if GeneralPostingSetup."Direct Cost Applied Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Direct Cost Applied Account", CreateGLAccountNo());
        // if GeneralPostingSetup."Overhead Applied Account" = '' then
        //     GeneralPostingSetup.Validate(GeneralPostingSetup."Overhead Applied Account", CreateGLAccountNo());
        // if GeneralPostingSetup."Purchase Variance Account" = '' then
        //     GeneralPostingSetup.Validate(GeneralPostingSetup."Purchase Variance Account", CreateGLAccountNo());

    end;

    /// <summary>
    /// SetGeneralPostingSetupPrepAccounts.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure SetGeneralPostingSetupPrepAccounts(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        // if GeneralPostingSetup."Sales Prepayments Account" = '' then
        //     GeneralPostingSetup.Validate(GeneralPostingSetup."Sales Prepayments Account", CreateGLAccountNo());
        // if GeneralPostingSetup."Purch. Prepayments Account" = '' then
        //     GeneralPostingSetup.Validate(GeneralPostingSetup."Purch. Prepayments Account", CreateGLAccountNo());

    end;

    /// <summary>
    /// SetGeneralPostingSetupPurchAccounts.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure SetGeneralPostingSetupPurchAccounts(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        if GeneralPostingSetup."Purch. Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Purch. Account", CreateGLAccountNo());
        if GeneralPostingSetup."Purch. Line Disc. Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Purch. Line Disc. Account", CreateGLAccountNo());
        if GeneralPostingSetup."Purch. Inv. Disc. Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Purch. Inv. Disc. Account", CreateGLAccountNo());
        if GeneralPostingSetup."Purch. Credit Memo Account" = '' then
            GeneralPostingSetup.Validate(GeneralPostingSetup."Purch. Credit Memo Account", CreateGLAccountNo());

    end;

    /// <summary>
    /// FindGeneralPostingSetupInvtBase.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure FindGeneralPostingSetupInvtBase(var GeneralPostingSetup: Record "General Posting Setup")
    begin
        GeneralPostingSetup.SetFilter("Gen. Bus. Posting Group", '<>%1', '');
        GeneralPostingSetup.SetFilter("Gen. Prod. Posting Group", '<>%1', '');
        GeneralPostingSetup.SetFilter("COGS Account", '<>%1', '');
        GeneralPostingSetup.SetFilter("Inventory Adjmt. Account", '<>%1', '');
        if SearchPostingType <> SearchPostingType::Purchase then
            GeneralPostingSetup.SetFilter("Sales Account", '<>%1', '');
        if SearchPostingType <> SearchPostingType::Sales then
            GeneralPostingSetup.SetFilter("Purch. Account", '<>%1', '');
        if not GeneralPostingSetup.FindFirst() then begin
            GeneralPostingSetup.SetRange("Purch. Account");
            GeneralPostingSetup.SetRange("Inventory Adjmt. Account");
            if GeneralPostingSetup.FindFirst() then begin
                GeneralPostingSetup.Validate("Purch. Account", CreateGLAccountNo());
                GeneralPostingSetup.Validate("Inventory Adjmt. Account", CreateGLAccountNo());
                GeneralPostingSetup.Modify(true);
            end else
                CreateGeneralPostingSetupInvt(GeneralPostingSetup);
        end;
    end;

    /// <summary>
    /// CreateGeneralPostingSetupInvt.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    procedure CreateGeneralPostingSetupInvt(var GeneralPostingSetup: Record "General Posting Setup")
    var
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        GenProductPostingGroup: Record "Gen. Product Posting Group";
    begin
        CreateGenBusPostingGroup(GenBusinessPostingGroup);
        CreateGenProdPostingGroup(GenProductPostingGroup);
        CreateGeneralPostingSetup(GeneralPostingSetup, GenBusinessPostingGroup.Code, GenProductPostingGroup.Code);
        GeneralPostingSetup.Validate("Sales Account", CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Account", CreateGLAccountNo());
        GeneralPostingSetup.Validate("COGS Account", CreateGLAccountNo());
        GeneralPostingSetup.Validate("Inventory Adjmt. Account", CreateGLAccountNo());
        GeneralPostingSetup.Modify(true);
    end;

    /// <summary>
    /// CreateGenBusPostingGroup.
    /// </summary>
    /// <param name="GenBusinessPostingGroup">VAR Record "Gen. Business Posting Group".</param>
    procedure CreateGenBusPostingGroup(var GenBusinessPostingGroup: Record "Gen. Business Posting Group")
    begin
        GenBusinessPostingGroup.Init();
        GenBusinessPostingGroup.Validate(
          Code,
          CopyStr(LibraryUtility.GenerateRandomCode(GenBusinessPostingGroup.FieldNo(Code), Database::"Gen. Business Posting Group"),
            1, LibraryUtility.GetFieldLength(Database::"Gen. Business Posting Group", GenBusinessPostingGroup.FieldNo(Code))));

        // Validating Code as Name because value is not important.
        GenBusinessPostingGroup.Validate(Description, GenBusinessPostingGroup.Code);
        GenBusinessPostingGroup.Insert(true);
    end;

    /// <summary>
    /// CreateGenProdPostingGroup.
    /// </summary>
    /// <param name="GenProductPostingGroup">VAR Record "Gen. Product Posting Group".</param>
    procedure CreateGenProdPostingGroup(var GenProductPostingGroup: Record "Gen. Product Posting Group")
    //var
    //    LibraryUtility: Codeunit "Library - Utility";
    begin
        GenProductPostingGroup.Init();
        GenProductPostingGroup.Validate(
          Code,
          CopyStr(LibraryUtility.GenerateRandomCode(GenProductPostingGroup.FieldNo(Code), Database::"Gen. Product Posting Group"),
            1, LibraryUtility.GetFieldLength(Database::"Gen. Product Posting Group", GenProductPostingGroup.FieldNo(Code))));

        // Validating Code as Name because value is not important.
        GenProductPostingGroup.Validate(Description, GenProductPostingGroup.Code);
        GenProductPostingGroup.Insert(true);
    end;

    /// <summary>
    /// CreateGeneralPostingSetup.
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    /// <param name="GenBusPostingGroup">Code[20].</param>
    /// <param name="GenProdPostingGroup">Code[20].</param>
    procedure CreateGeneralPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        GeneralPostingSetup.Init();
        GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        GeneralPostingSetup.Insert(true);
    end;

    /// <summary>
    /// CreateGLAccountNo.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure CreateGLAccountNo(): Code[20]
    var
        GLAccount: Record "G/L Account";
    begin
        CreateGLAccount(GLAccount);
        exit(GLAccount."No.");
    end;

}

