/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079205 "BET FN Size Run List"
{
    // BEDAV   USC 23.07.14 - Fktn. GetSelectionFilter, SetSelection
    // beterna ROP 07.06.18 - #1141 Anzeige Sizes 21..40, Array G_G Dim 30 --> 40, OnAfterGetRecord()
    // beterna ROP 03.07.18 - #1139 Fkt. Ländergrößen
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Size Runs';
    CardPageID = "BET FN Size Run Card";
    PageType = List;
    SourceTable = "BET FN Size Runs Total";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                Editable = false;
                FreezeColumn = "No. of Sizes";
                ShowCaption = false;
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group.';
                    Visible = false;
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group Sequence.';
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Sizes"; Rec."No. of Sizes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Sizes.';
                }
                field("G_G[1]"; G_G[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                    Caption = 'Size 1';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[2]"; G_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                    Caption = 'Size 2';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[3]"; G_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 3.';
                    Caption = 'Size 3';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[4]"; G_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 4.';
                    Caption = 'Size 4';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[5]"; G_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 5.';
                    Caption = 'Size 5';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[6]"; G_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 6.';
                    Caption = 'Size 6';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[7]"; G_G[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 7.';
                    Caption = 'Size 7';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[8]"; G_G[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 8.';
                    Caption = 'Size 8';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[9]"; G_G[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 9.';
                    Caption = 'Size 9';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[10]"; G_G[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 10.';
                    Caption = 'Size 10';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[11]"; G_G[11])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 11.';
                    Caption = 'Size 11';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[12]"; G_G[12])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 12.';
                    Caption = 'Size 12';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[13]"; G_G[13])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 13.';
                    Caption = 'Size 13';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[14]"; G_G[14])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 14.';
                    Caption = 'Size 14';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[15]"; G_G[15])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 15.';
                    Caption = 'Size 15';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[16]"; G_G[16])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 16.';
                    Caption = 'Size 16';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[17]"; G_G[17])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 17.';
                    Caption = 'Size 17';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[18]"; G_G[18])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 18.';
                    Caption = 'Size 18';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[19]"; G_G[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 19.';
                    Caption = 'Size 19';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[20]"; G_G[20])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 20.';
                    Caption = 'Size 20';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[21]"; G_G[21])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 21.';
                    Caption = 'Size 21';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[22]"; G_G[22])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 22.';
                    Caption = 'Size 22';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[23]"; G_G[23])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 23.';
                    Caption = 'Size 23';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[24]"; G_G[24])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 24.';
                    Caption = 'Size 24';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[25]"; G_G[25])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 25.';
                    Caption = 'Size 25';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[26]"; G_G[26])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 26.';
                    Caption = 'Size 26';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[27]"; G_G[27])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 27.';
                    Caption = 'Size 27';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[28]"; G_G[28])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 28.';
                    Caption = 'Size 28';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[29]"; G_G[29])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 29.';
                    Caption = 'Size 29';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[30]"; G_G[30])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 30.';
                    Caption = 'Size 30';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[31]"; G_G[31])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 31.';
                    Caption = 'Size 31';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[32]"; G_G[32])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 32.';
                    Caption = 'Size 32';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[33]"; G_G[33])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 33.';
                    Caption = 'Size 33';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[34]"; G_G[34])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 34.';
                    Caption = 'Size 34';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[35]"; G_G[35])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 35.';
                    Caption = 'Size 35';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[36]"; G_G[36])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 36.';
                    Caption = 'Size 36';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[37]"; G_G[37])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 37.';
                    Caption = 'Size 37';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[38]"; G_G[38])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 38.';
                    Caption = 'Size 38';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[39]"; G_G[39])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 39.';
                    Caption = 'Size 39';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[40]"; G_G[40])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 40.';
                    Caption = 'Size 40';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Size &Run")
            {
                Caption = 'Size &Run';
                action(Sizes)
                {
                    ApplicationArea = All;
                    Caption = 'Sizes';
                    Tooltip = 'Sizes';
                    Image = List;
                    RunObject = Page "BET FN Sizes Assigned";
                    RunPageLink = "Size Run" = FIELD(Code);
                    RunPageView = SORTING("Size Run", Sequence, Size)
                                  ORDER(Ascending);
                }
            }
            action("Country Size Translation")
            {
                ApplicationArea = All;
                Caption = 'Country Size Translation';
                Tooltip = 'Country Size Translation';
                Image = CountryRegion;
                RunObject = Page "BET FN Country Size Tranln";
                RunPageLink = "Size Run" = FIELD(Code);
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Country Size Translation_Promoted"; "Country Size Translation")
                {
                }
                actionref(Sizes_Promoted; Sizes)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        DimLimit_L: Integer;
    begin
        Clear(G_G);
        SizesAssi_GT.Reset();
        SizesAssi_GT.SetCurrentKey("Size Run", Sequence);
        SizesAssi_GT.SetRange("Size Run", Rec.Code);
        i_G := 0;

        //FN ROP 07.06.18...
        if Over20SizesVisible_G then
            DimLimit_L := 40
        else
            DimLimit_L := 30;
        // ...FN ROP 07.06.18

        if SizesAssi_GT.FindSet() then
            repeat
                i_G := i_G + 1;
                G_G[i_G] := SizesAssi_GT.Size;
            //FN ROP 07.06.18...
            until (i_G = DimLimit_L) or (SizesAssi_GT.Next() = 0)
        //statt:until (i_G = 30) OR (SizesAssi_GT.Next() = 0)
        // ...FN ROP 07.06.18
    end;

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();

        Over20SizesVisible_G := true;//FN ROP 07.06.18
    end;

    var
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        G_G: array[40] of Code[10];
        i_G: Integer;
        Over20SizesVisible_G: Boolean;

    procedure GetSelectionFilter(): Text
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 23.07.14..
        CurrPage.SetSelectionFilter(SizeRunsTotal_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForSizeRun_FN(SizeRunsTotal_LT));
        // ..BEDAV USC 23.07.14
    end;

    procedure SetSelection(var SizeRunsTotal_PT: Record "BET FN Size Runs Total")
    begin
        // BEDAV USC 23.07.14
        CurrPage.SetSelectionFilter(SizeRunsTotal_PT);
    end;

    /// <summary>
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

