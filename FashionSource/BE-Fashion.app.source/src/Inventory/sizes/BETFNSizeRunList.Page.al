/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079205 "BET FN Size Run List"
{
    AccessByPermission = tabledata "BET FN Size Runs Total" = r;
    ApplicationArea = All;
    Caption = 'Size Runs';
    CardPageId = "BET FN Size Run Card";
    PageType = List;
    SourceTable = "BET FN Size Runs Total";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Size Runs Total" = r,
        tabledata "BET FN Sizes Assigned" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                Editable = false;
                FreezeColumn = "No. of Sizes";
                ShowCaption = false;
                field("Size Run Group"; Rec."Size Run Group")
                {
                    Visible = false;
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Sizes"; Rec."No. of Sizes")
                {
                }
                field("G_G[1]"; G_G[1])
                {
                    ToolTip = 'Specifies the Size 1.';
                    Caption = 'Size 1';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[2]"; G_G[2])
                {
                    ToolTip = 'Specifies the Size 2.';
                    Caption = 'Size 2';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[3]"; G_G[3])
                {
                    ToolTip = 'Specifies the Size 3.';
                    Caption = 'Size 3';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[4]"; G_G[4])
                {
                    ToolTip = 'Specifies the Size 4.';
                    Caption = 'Size 4';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[5]"; G_G[5])
                {
                    ToolTip = 'Specifies the Size 5.';
                    Caption = 'Size 5';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[6]"; G_G[6])
                {
                    ToolTip = 'Specifies the Size 6.';
                    Caption = 'Size 6';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[7]"; G_G[7])
                {
                    ToolTip = 'Specifies the Size 7.';
                    Caption = 'Size 7';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[8]"; G_G[8])
                {
                    ToolTip = 'Specifies the Size 8.';
                    Caption = 'Size 8';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[9]"; G_G[9])
                {
                    ToolTip = 'Specifies the Size 9.';
                    Caption = 'Size 9';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[10]"; G_G[10])
                {
                    ToolTip = 'Specifies the Size 10.';
                    Caption = 'Size 10';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[11]"; G_G[11])
                {
                    ToolTip = 'Specifies the Size 11.';
                    Caption = 'Size 11';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[12]"; G_G[12])
                {
                    ToolTip = 'Specifies the Size 12.';
                    Caption = 'Size 12';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[13]"; G_G[13])
                {
                    ToolTip = 'Specifies the Size 13.';
                    Caption = 'Size 13';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[14]"; G_G[14])
                {
                    ToolTip = 'Specifies the Size 14.';
                    Caption = 'Size 14';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[15]"; G_G[15])
                {
                    ToolTip = 'Specifies the Size 15.';
                    Caption = 'Size 15';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[16]"; G_G[16])
                {
                    ToolTip = 'Specifies the Size 16.';
                    Caption = 'Size 16';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[17]"; G_G[17])
                {
                    ToolTip = 'Specifies the Size 17.';
                    Caption = 'Size 17';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[18]"; G_G[18])
                {
                    ToolTip = 'Specifies the Size 18.';
                    Caption = 'Size 18';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[19]"; G_G[19])
                {
                    ToolTip = 'Specifies the Size 19.';
                    Caption = 'Size 19';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[20]"; G_G[20])
                {
                    ToolTip = 'Specifies the Size 20.';
                    Caption = 'Size 20';
                    Editable = false;
                    Width = 7;
                }
                field("G_G[21]"; G_G[21])
                {
                    ToolTip = 'Specifies the Size 21.';
                    Caption = 'Size 21';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[22]"; G_G[22])
                {
                    ToolTip = 'Specifies the Size 22.';
                    Caption = 'Size 22';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[23]"; G_G[23])
                {
                    ToolTip = 'Specifies the Size 23.';
                    Caption = 'Size 23';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[24]"; G_G[24])
                {
                    ToolTip = 'Specifies the Size 24.';
                    Caption = 'Size 24';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[25]"; G_G[25])
                {
                    ToolTip = 'Specifies the Size 25.';
                    Caption = 'Size 25';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[26]"; G_G[26])
                {
                    ToolTip = 'Specifies the Size 26.';
                    Caption = 'Size 26';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[27]"; G_G[27])
                {
                    ToolTip = 'Specifies the Size 27.';
                    Caption = 'Size 27';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[28]"; G_G[28])
                {
                    ToolTip = 'Specifies the Size 28.';
                    Caption = 'Size 28';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[29]"; G_G[29])
                {
                    ToolTip = 'Specifies the Size 29.';
                    Caption = 'Size 29';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[30]"; G_G[30])
                {
                    ToolTip = 'Specifies the Size 30.';
                    Caption = 'Size 30';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[31]"; G_G[31])
                {
                    ToolTip = 'Specifies the Size 31.';
                    Caption = 'Size 31';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[32]"; G_G[32])
                {
                    ToolTip = 'Specifies the Size 32.';
                    Caption = 'Size 32';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[33]"; G_G[33])
                {
                    ToolTip = 'Specifies the Size 33.';
                    Caption = 'Size 33';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[34]"; G_G[34])
                {
                    ToolTip = 'Specifies the Size 34.';
                    Caption = 'Size 34';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[35]"; G_G[35])
                {
                    ToolTip = 'Specifies the Size 35.';
                    Caption = 'Size 35';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[36]"; G_G[36])
                {
                    ToolTip = 'Specifies the Size 36.';
                    Caption = 'Size 36';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[37]"; G_G[37])
                {
                    ToolTip = 'Specifies the Size 37.';
                    Caption = 'Size 37';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[38]"; G_G[38])
                {
                    ToolTip = 'Specifies the Size 38.';
                    Caption = 'Size 38';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[39]"; G_G[39])
                {
                    ToolTip = 'Specifies the Size 39.';
                    Caption = 'Size 39';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
                field("G_G[40]"; G_G[40])
                {
                    ToolTip = 'Specifies the Size 40.';
                    Caption = 'Size 40';
                    Editable = false;
                    Visible = Over20SizesVisible_G;
                    Width = 7;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Size &Run")
            {
                Caption = 'Size Run';
                action(Sizes)
                {
                    Caption = 'Sizes';
                    ToolTip = 'Sizes';
                    Image = List;
                    RunObject = page "BET FN Sizes Assigned";
                    RunPageLink = "Size Run" = field(Code);
                    RunPageView = sorting("Size Run", Sequence, Size)
                                  order(ascending);
                }
            }
            action("Country Size Translation")
            {
                Caption = 'Country Size Translation';
                ToolTip = 'Country Size Translation';
                Image = CountryRegion;
                RunObject = page "BET FN Country Size Tranln";
                RunPageLink = "Size Run" = field(Code);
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
        if Over20SizesVisible_G then
            DimLimit_L := 40
        else
            DimLimit_L := 30;

        if SizesAssi_GT.FindSet() then
            repeat
                i_G := i_G + 1;
                G_G[i_G] := SizesAssi_GT.Size;
            until (i_G = DimLimit_L) or (SizesAssi_GT.Next() = 0)
        //statt:until (i_G = 30) OR (SizesAssi_GT.Next() = 0)
    end;

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        Over20SizesVisible_G := true;
    end;

    var
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        Over20SizesVisible_G: Boolean;
        G_G: array[40] of Code[10];
        i_G: Integer;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNSizeRunsTotal);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNSizeRunsTotal, BETFNSizeRunsTotal.FieldNo(Code)));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="SizeRunsTotal_PT">VAR Record "BET FN Size Runs Total".</param>
    procedure SetSelection(var SizeRunsTotal_PT: Record "BET FN Size Runs Total")
    begin
        CurrPage.SetSelectionFilter(SizeRunsTotal_PT);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

