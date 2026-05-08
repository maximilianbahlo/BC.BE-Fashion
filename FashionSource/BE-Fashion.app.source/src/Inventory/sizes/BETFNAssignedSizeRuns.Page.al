/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079206 "BET FN Assigned Size Runs"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Assigned Size Runs';
    DataCaptionFields = "Item No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Size Runs Assigned";
    Extensible = true;
    Permissions = tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    trigger OnValidate()
                    begin
                        CalculateAllSizesText();
                        CurrPage.Update();
                    end;
                }
                field(AllSizes_G; AllSizesText_G)
                {
                    ToolTip = 'Specifies the Sizes.';
                    Caption = 'Sizes';
                    Editable = false;
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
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
    }

    trigger OnAfterGetRecord()
    begin
        CalculateAllSizesText();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        AllSizesText_G := '';
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    var
        SizesAssigned_GT: Record "BET FN Sizes Assigned";
        AllSizesText_G: Text[200];

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNSizeRunsAssigned);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNSizeRunsAssigned, BETFNSizeRunsAssigned.FieldNo("Size Run")));
    end;

    local procedure CalculateAllSizesText()
    var
        Delimiter_L: Text[10];
    begin
        AllSizesText_G := '';
        SizesAssigned_GT.Reset();
        SizesAssigned_GT.SetCurrentKey("Size Run", Sequence);
        SizesAssigned_GT.SetRange("Size Run", Rec."Size Run");
        if SizesAssigned_GT.Find('-') then
            repeat
                Delimiter_L := '  ';
                if (StrLen(SizesAssigned_GT.Size) + StrLen(AllSizesText_G) + StrLen(Delimiter_L)) <= MaxStrLen(AllSizesText_G) then
                    AllSizesText_G := CopyStr(AllSizesText_G + SizesAssigned_GT.Size + Delimiter_L, 1, MaxStrLen(AllSizesText_G));
            until SizesAssigned_GT.Next() = 0;
        AllSizesText_G := DelChr(AllSizesText_G, '>', ' ');
    end;
}

