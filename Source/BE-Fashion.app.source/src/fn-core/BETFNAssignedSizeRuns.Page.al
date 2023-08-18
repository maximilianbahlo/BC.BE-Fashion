/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079206 "BET FN Assigned Size Runs"
{
    // beterna MTH 31.05.18 Setzen der Globalen Variablen
    // beterna ROP 11.06.18 #1141, Anp.OnAfterGetRecord

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Size Runs';
    DataCaptionFields = "Item No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Size Runs Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();    //beterna MTH 31.05.18
                    end;
                }
                field(AllSizes_G; AllSizesText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sizes.';
                    Caption = 'Sizes';
                    Editable = false;
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group.';
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group Sequence.';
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
    }

    trigger OnAfterGetRecord()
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
                if (StrLen(SizesAssigned_GT.Size) + StrLen(AllSizesText_G) + StrLen(Delimiter_L)) <= MaxStrLen(AllSizesText_G) then //FN ROP 11.06.18
                    AllSizesText_G := AllSizesText_G + SizesAssigned_GT.Size + Delimiter_L;
            until SizesAssigned_GT.Next() = 0;
        AllSizesText_G := DelChr(AllSizesText_G, '>', ' ');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        AllSizesText_G := '';   //beterna MTH 31.05.18
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    var
        SizesAssigned_GT: Record "BET FN Sizes Assigned";
        AllSizesText_G: Text[200];

    procedure GetSelectionFilter(): Text
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNSizeRunsAssigned);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilterForSizeRunsAssigned_FN(BETFNSizeRunsAssigned));
    end;
}

