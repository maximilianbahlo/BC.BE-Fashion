/// <summary>
/// [lot]
/// Modules: 
/// </summary>
page 5079211 "BET FN Lot Card"
{
    // BEDAV USC 15.07.15 InsertAllowed auf No gesetzt, da Funktionsaufruf "Errichte Lots" auf Artikelkarte verwendet werden soll
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV DAN 21.10.16 Neue Farben zufügen in existierendes Lot

    Caption = 'Lot Card';
    DataCaptionFields = "Item No.", "Lot Code";
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Lot Header";
    UsageCategory = None;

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
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Lot Code"; Rec."Lot Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Code.';
                        Editable = false;
                    }
                    field("Lot Description"; Rec."Lot Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Description.';
                        Editable = false;
                    }
                    field("Size Run Group"; Rec."Size Run Group")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run Group.';

                        trigger OnValidate()
                        begin
                            // BEDAV THK 14.04.16...
                            if (Rec."Size Run Group" <> '') and (Rec."Size Run Group" <> xRec."Size Run Group") then
                                CheckSizeRun(Rec."Item No.", Rec."Size Run Group", Rec."Size Run");
                            // ...BEDAV THK 14.04.16
                        end;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';

                        trigger OnValidate()
                        begin
                            // BEDAV THK 14.04.16...
                            if (Rec."Size Run" <> '') and (Rec."Size Run" <> xRec."Size Run") then
                                CheckSizeRun(Rec."Item No.", Rec."Size Run Group", Rec."Size Run");
                            // ...BEDAV THK 14.04.16
                        end;
                    }
                }
                group(Control1117300004)
                {
                    ShowCaption = false;
                    field("Lot Type"; Rec."Lot Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lot Type.';
                        Editable = false;
                    }
                    field("No. of Colours"; Rec."No. of Colours")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Colours.';
                    }
                    field("Total Quantity (Base)"; Rec."Total Quantity (Base)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity (Base).';
                    }
                    field("Total Amount"; Rec."Total Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Amount.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("EAN-Code"; Rec."EAN-Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN Code.';
                        Editable = false;
                    }
                    field("Shop Class Code"; Rec."Shop Class Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shop Class Code.';
                    }
                    field("No. of Lots"; Rec."No. of Lots")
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

                    trigger OnAction()
                    var
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if Rec."EAN-Code" = '' then begin
                            if not Confirm(CreateEanCardQst, false) then
                                exit;
                            Rec.CreateEANCard(Rec);
                        end;
                    end;
                }
                action("Create &Target Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Target Quantity';
                    Tooltip = 'Create &Target Quantity';
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        LotHead_GT.SetRange("Item No.", Rec."Item No.");
                        LotHead_GT.SetRange("Lot Code", Rec."Lot Code");
                        Report.RunModal(Report::"BET FN Transfer Receipt FN", true, false, LotHead_GT);
                    end;
                }
                action("Add New Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Add New Colours';
                    Tooltip = 'Add New Colours';
                    Image = Add;

                    trigger OnAction()
                    begin
                        AllColours_G := true;
                        CurrPage.SubForm.Page.CallTempLotMatrix(Rec, AllColours_G);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Add New Colours_Promoted"; "Add New Colours")
                {
                }
                actionref("Create &EAN_Promoted"; "Create &EAN")
                {
                }
                actionref("Create &Target Quantity_Promoted"; "Create &Target Quantity")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // BEDAV THK 14.04.16...
        if (Rec."Item No." <> ItemNo_G) or (Rec."Lot Code" <> LotCode_G) then begin
            ItemNo_G := Rec."Item No.";
            LotCode_G := Rec."Lot Code";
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

