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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                    TableRelation = "BET FN Identification Card";
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Editable = false;
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Ident No.';
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign No.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; Rec.FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                    CaptionClass = DimCaption_G[1];
                    Editable = false;
                }
                field(FDim2; Rec.FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                    CaptionClass = DimCaption_G[2];
                    Editable = false;
                }
                field(FDim3; Rec.FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                    CaptionClass = DimCaption_G[3];
                    Editable = false;
                }
                field(FDim4; Rec.FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                    CaptionClass = DimCaption_G[4];
                    Editable = false;
                }
                field(FDim5; Rec.FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                    CaptionClass = DimCaption_G[5];
                    Editable = false;
                }
                field(FDim6; Rec.FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                    CaptionClass = DimCaption_G[6];
                    Editable = false;
                }
                field(FDim7; Rec.FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                    CaptionClass = DimCaption_G[7];
                    Editable = false;
                }
                field(FDim8; Rec.FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                    CaptionClass = DimCaption_G[8];
                    Editable = false;
                }
                field(FDim9; Rec.FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                    CaptionClass = DimCaption_G[9];
                    Editable = false;
                }
                field(FDim10; Rec.FDim10)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                    CaptionClass = DimCaption_G[10];
                    Editable = false;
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
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Identnumber")
            {
                Caption = '&Identnumber';
                action("&Statistics")
                {
                    ApplicationArea = All;
                    Caption = '&Statistics';
                    Tooltip = 'Statistics';
                    Image = Statistics;
                    RunObject = Page "BET FN ID Crd Stats";
                    RunPageLink = "No." = FIELD("No.");
                    RunPageView = SORTING("No.");
                    ShortCutKey = 'F7';
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("&Remaining Quantity")
                    {
                        ApplicationArea = All;
                        Caption = '&Remaining Quantity';
                        Tooltip = 'Remaining Quantity';
                        Image = ItemLedger;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&All Entries';
                        Tooltip = 'All Entries';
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

