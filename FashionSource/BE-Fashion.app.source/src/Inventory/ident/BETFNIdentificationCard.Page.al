/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079438 "BET FN Identification Card"
{
    Caption = 'Ident-Card';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Identification Card";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Default Dim" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                    TableRelation = "BET FN Identification Card";
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Editable = false;
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Season; Rec.Season)
                {
                }
                field("Campaign No."; Rec."Campaign No.")
                {
                }
                field(Brand; Rec.Brand)
                {
                }
                field(Division; Rec.Division)
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; Rec.FDim1)
                {
                    CaptionClass = DimCaption[1];
                    Editable = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    CaptionClass = DimCaption[2];
                    Editable = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    CaptionClass = DimCaption[3];
                    Editable = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    CaptionClass = DimCaption[4];
                    Editable = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    CaptionClass = DimCaption[5];
                    Editable = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    CaptionClass = DimCaption[6];
                    Editable = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    CaptionClass = DimCaption[7];
                    Editable = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    CaptionClass = DimCaption[8];
                    Editable = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    CaptionClass = DimCaption[9];
                    Editable = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    CaptionClass = DimCaption[10];
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Identnumber")
            {
                Caption = 'Identnumber';
                action("&Statistics")
                {
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = page "BET FN ID Crd Stats";
                    RunPageLink = "No." = field("No.");
                    RunPageView = sorting("No.");
                    ShortcutKey = 'F7';
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("&Remaining Quantity")
                    {
                        Caption = 'Remaining Quantity';
                        ToolTip = 'Remaining Quantity';
                        Image = ItemLedger;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';

                        trigger OnAction()
                        begin
#pragma warning disable AL0432
                            Rec.ShowEntries(true);
#pragma warning restore AL0432
                        end;
                    }
                    action("&All Entries")
                    {
                        Caption = 'All Entries';
                        ToolTip = 'All Entries';
                        Image = ItemLedger;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';

                        trigger OnAction()
                        begin
#pragma warning disable AL0432
                            Rec.ShowEntries(false);
#pragma warning restore AL0432
                        end;
                    }
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Statistics_Promoted"; "&Statistics")
                {
                }
#pragma warning disable AL0432
                actionref("&Remaining Quantity_Promoted"; "&Remaining Quantity")
#pragma warning restore AL0432
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                }
#pragma warning disable AL0432
                actionref("&All Entries_Promoted"; "&All Entries")
#pragma warning restore AL0432
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                    ObsoleteTag = '27.5';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowDim();
    end;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Identification Card");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Identification Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Identification Card");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        DimCaption: array[10] of Text[30];

    procedure ShowDim()
    var
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
    begin
        BETFNFashionDefaultDim.FashDimCaptions(DimCaption);
    end;
}

