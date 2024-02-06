/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079438 "BET FN Identification Card"
{
    // beterna DAN 27.09.17 #1011 Neu wiederhergestellt für Identnummern

    Caption = 'Ident-Card';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Identification Card";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                    TableRelation = "BET FN Identification Card";
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                    Editable = false;
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                    ToolTip = 'Specifies the Main Ident No.';
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Campaign No."; Rec."Campaign No.")
                {
                    ToolTip = 'Specifies the Campaign No.';
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the Brand.';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; Rec.FDim1)
                {
                    ToolTip = 'Specifies the Fashion Dimension 1.';
                    CaptionClass = DimCaption_G[1];
                    Editable = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    ToolTip = 'Specifies the Fashion Dimension 2.';
                    CaptionClass = DimCaption_G[2];
                    Editable = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    ToolTip = 'Specifies the Fashion Dimension 3.';
                    CaptionClass = DimCaption_G[3];
                    Editable = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    ToolTip = 'Specifies the Fashion Dimension 4.';
                    CaptionClass = DimCaption_G[4];
                    Editable = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    ToolTip = 'Specifies the Fashion Dimension 5.';
                    CaptionClass = DimCaption_G[5];
                    Editable = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    ToolTip = 'Specifies the Fashion Dimension 6.';
                    CaptionClass = DimCaption_G[6];
                    Editable = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    ToolTip = 'Specifies the Fashion Dimension 7.';
                    CaptionClass = DimCaption_G[7];
                    Editable = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    ToolTip = 'Specifies the Fashion Dimension 8.';
                    CaptionClass = DimCaption_G[8];
                    Editable = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    ToolTip = 'Specifies the Fashion Dimension 9.';
                    CaptionClass = DimCaption_G[9];
                    Editable = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    ToolTip = 'Specifies the Fashion Dimension 10.';
                    CaptionClass = DimCaption_G[10];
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

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        Caption = 'All Entries';
                        ToolTip = 'All Entries';
                        Image = ItemLedger;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(false);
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
                actionref("&Remaining Quantity_Promoted"; "&Remaining Quantity")
                {
                }
                actionref("&All Entries_Promoted"; "&All Entries")
                {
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
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Identification Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Identification Card");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        DimCaption_G: array[10] of Text[30];

    procedure ShowDim()
    var
        FashionDefDim_LT: Record "BET FN Fashion Default Dim";
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
    end;
}

