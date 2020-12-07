/// <summary>
/// [lot]
/// Modules: 
/// </summary>
page 5079211 "BET FN Lot Card"
{
    // BEDAV USC 15.07.15 InsertAllowed auf No gesetzt, da Funktionsaufruf "Errichte Lots" auf Artikelkarte verwendet werden soll
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV DAN 21.10.16 Neue Farben zufügen in existierendes Lot

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Lot Card';
    DataCaptionFields = "Item No.", "Lot Code";
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Lot Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300002)
                {
                    ShowCaption = false;
                    field("Item No."; "Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Lot Code"; "Lot Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Code.';
                        Editable = false;
                    }
                    field("Lot Description"; "Lot Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Description.';
                        Editable = false;
                    }
                    field("Size Run Group"; "Size Run Group")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run Group.';

                        trigger OnValidate()
                        begin
                            // BEDAV THK 14.04.16...
                            if ("Size Run Group" <> '') and ("Size Run Group" <> xRec."Size Run Group") then
                                CheckSizeRun("Item No.", "Size Run Group", "Size Run");
                            // ...BEDAV THK 14.04.16
                        end;
                    }
                    field("Size Run"; "Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';

                        trigger OnValidate()
                        begin
                            // BEDAV THK 14.04.16...
                            if ("Size Run" <> '') and ("Size Run" <> xRec."Size Run") then
                                CheckSizeRun("Item No.", "Size Run Group", "Size Run");
                            // ...BEDAV THK 14.04.16
                        end;
                    }
                }
                group(Control1117300004)
                {
                    ShowCaption = false;
                    field("Lot Type"; "Lot Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Type.';
                        Editable = false;
                    }
                    field("No. of Colours"; "No. of Colours")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Colours.';
                    }
                    field("Total Quantity (Base)"; "Total Quantity (Base)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity (Base).';
                    }
                    field("Total Amount"; "Total Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Amount.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("EAN-Code"; "EAN-Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN-Code.';
                        Editable = false;
                    }
                    field("Shop Class Code"; "Shop Class Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shop Class Code.';
                    }
                    field("No. of Lots"; "No. of Lots")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Lots.';
                    }
                }
            }
            part(SubForm; "BET FN Lot Line Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Lot Code" = FIELD("Lot Code");
                SubPageView = SORTING("Item No.", "Lot Code");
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create &EAN")
                {
                    ApplicationArea = All;
                    Caption = 'Create &EAN';
                    Tooltip = 'Create &EAN';
                    Image = BarCode;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CreateEanCardQst: Label 'Create EAN Card now?';
                    begin
                        if "EAN-Code" = '' then begin
                            if not Confirm(CreateEanCardQst, false) then
                                exit;
                            CreateEANCard(Rec);
                        end;
                    end;
                }
                action("Create &Target Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Target Quantity';
                    Tooltip = 'Create &Target Quantity';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        LotHead_GT.SetRange("Item No.", "Item No.");
                        LotHead_GT.SetRange("Lot Code", "Lot Code");
                        Report.RunModal(Report::"BET FN Transfer Receipt FN", true, false, LotHead_GT);
                    end;
                }
                action("Add New Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Add New Colours';
                    Tooltip = 'Add New Colours';
                    Image = Add;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        AllColours_G := true;
                        CurrPage.SubForm.Page.CallTempLotMatrix(Rec, AllColours_G);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // BEDAV THK 14.04.16...
        if ("Item No." <> ItemNo_G) or ("Lot Code" <> LotCode_G) then begin
            ItemNo_G := "Item No.";
            LotCode_G := "Lot Code";
            AllColours_G := false;  //BEDAV DAN 21.10.16
            CurrPage.SubForm.Page.CallTempLotMatrix(Rec, false);
        end;
        // ...BEDAV THK 14.04.16
    end;

    var
        LotHead_GT: Record "BET FN Lot Header";
        ItemNo_G: Code[20];
        LotCode_G: Code[10];
        AllColours_G: Boolean;

    local procedure CheckSizeRun(ItemNo_P: Code[20]; SizeRunGroup_P: Code[10]; SizeRun_P: Code[10])
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizeRunMustBeAssignedErr: Label 'Size run must be assigned to item.';
    begin
        // BEDAV THK 14.04.16
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_P);
        if SizeRun_P <> '' then
            SizeRunsAssigned_LT.SetRange("Size Run", SizeRun_P);
        if SizeRunGroup_P <> '' then
            SizeRunsAssigned_LT.SetRange("Size Run Group", SizeRunGroup_P);
        if SizeRunsAssigned_LT.IsEmpty() then
            Error(SizeRunMustBeAssignedErr);
        CurrPage.SubForm.Page.CallTempLotMatrix(Rec, AllColours_G);
    end;
}

