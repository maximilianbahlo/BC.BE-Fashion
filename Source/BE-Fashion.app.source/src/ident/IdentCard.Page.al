page 5079438 "Ident Card"
{
    // beterna DAN 27.09.17 #1011 Neu wiederhergestellt für Identnummern

    Caption = 'Ident-Card';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Ident Card";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                    TableRelation = "Ident Card";
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Editable = false;
                }
                field("Main Ident No."; "Main Ident No.")
                {
                    Editable = false;
                }
                field("Document No."; "Document No.")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Season; Season)
                {
                }
                field("Campaign No."; "Campaign No.")
                {
                }
                field(Brand; Brand)
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                field(FDim1; FDim1)
                {
                    CaptionClass = DimCaption_G[1];
                    Editable = false;
                }
                field(FDim2; FDim2)
                {
                    CaptionClass = DimCaption_G[2];
                    Editable = false;
                }
                field(FDim3; FDim3)
                {
                    CaptionClass = DimCaption_G[3];
                    Editable = false;
                }
                field(FDim4; FDim4)
                {
                    CaptionClass = DimCaption_G[4];
                    Editable = false;
                }
                field(FDim5; FDim5)
                {
                    CaptionClass = DimCaption_G[5];
                    Editable = false;
                }
                field(FDim6; FDim6)
                {
                    CaptionClass = DimCaption_G[6];
                    Editable = false;
                }
                field(FDim7; FDim7)
                {
                    CaptionClass = DimCaption_G[7];
                    Editable = false;
                }
                field(FDim8; FDim8)
                {
                    CaptionClass = DimCaption_G[8];
                    Editable = false;
                }
                field(FDim9; FDim9)
                {
                    CaptionClass = DimCaption_G[9];
                    Editable = false;
                }
                field(FDim10; FDim10)
                {
                    CaptionClass = DimCaption_G[10];
                    Editable = false;
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("&Identnumber")
            {
                Caption = '&Identnumber';
                action("&Statistics")
                {
                    Caption = '&Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Ident Card Statistic";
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
                        Caption = '&Remaining Quantity';
                        Image = ItemLedger;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        Caption = '&All Entries';
                        Image = ItemLedger;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            ShowEntries(false);
                        end;
                    }
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowDim();
    end;

    var
        DimCaption_G: array[10] of Text[30];

    [Scope('OnPrem')]
    procedure ShowDim()
    var
        FashionDefDim_LT: Record "Fashion Default Dimension";
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
    end;
}

