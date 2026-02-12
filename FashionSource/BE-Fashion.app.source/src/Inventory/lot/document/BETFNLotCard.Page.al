namespace BeTerna.Fashion.Inventory.Lot.Document;

using System.Utilities;

page 5079211 "BET FN Lot Card"
{

    Caption = 'Lot Card';
    DataCaptionFields = "Item No.", "Lot Code";
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Lot Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Lot Header" = r,
                      tabledata "BET FN Size Runs Assigned" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300002)
                {
                    ShowCaption = false;
                    field("Item No."; Rec."Item No.")
                    {
                        Editable = false;
                    }
                    field("Lot Code"; Rec."Lot Code")
                    {
                        Editable = false;
                    }
                    field("Lot Description"; Rec."Lot Description")
                    {
                        Editable = false;
                    }
                    field("Size Run Group"; Rec."Size Run Group")
                    {
                        trigger OnValidate()
                        begin
                            if (Rec."Size Run Group" <> '') and (Rec."Size Run Group" <> xRec."Size Run Group") then
                                CheckSizeRun(Rec."Item No.", Rec."Size Run Group", Rec."Size Run");
                        end;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        trigger OnValidate()
                        begin
                            if (Rec."Size Run" <> '') and (Rec."Size Run" <> xRec."Size Run") then
                                CheckSizeRun(Rec."Item No.", Rec."Size Run Group", Rec."Size Run");
                        end;
                    }
                }
                group(Control1117300004)
                {
                    ShowCaption = false;
                    field("Lot Type"; Rec."Lot Type")
                    {
                        Editable = false;
                    }
                    field("No. of Colours"; Rec."No. of Colours")
                    {
                    }
                    field("Total Quantity (Base)"; Rec."Total Quantity (Base)")
                    {
                    }
                    field("Total Amount"; Rec."Total Amount")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("EAN-Code"; Rec."EAN-Code")
                    {
                        Editable = false;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
                        ObsoleteTag = '26.3';
                    }
                    field("GTIN Code"; Rec."GTIN Code")
                    {
                        Editable = false;
                    }
                    field("Shop Class Code"; Rec."Shop Class Code")
                    {
                    }
                    field("No. of Lots"; Rec."No. of Lots")
                    {
                    }
                }
            }
            part(SubForm; "BET FN Lot Line Subpage")
            {
                SubPageLink = "Item No." = field("Item No."),
                              "Lot Code" = field("Lot Code");
                SubPageView = sorting("Item No.", "Lot Code");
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create &EAN")
                {
                    Caption = 'Create EAN';
                    ToolTip = 'Create EAN';
                    Image = BarCode;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new action immediately.';
                    ObsoleteTag = '26.3';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if Rec."EAN-Code" = '' then begin
                            if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                                exit;
#pragma warning disable AL0432                                
                            Rec.CreateEANCard(Rec);
#pragma warning restore AL0432
                        end;
                    end;
                }
                action("Create &GTIN")
                {
                    Caption = 'Create GTIN';
                    ToolTip = 'Create GTIN';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateEanCardQst: Label 'Create EAN Codes now?';
                    begin
                        if Rec."GTIN Code" = '' then begin
                            if not ConfirmManagement.GetResponse(CreateEanCardQst, false) then
                                exit;

                            Rec.CreateGTINCard();
                        end;
                    end;
                }

                action("Create &Target Quantity")
                {
                    Caption = 'Create Target Quantity';
                    ToolTip = 'Create Target Quantity';
                    Image = CreateDocument;
                    Visible = false;

                    trigger OnAction()
                    begin
                        LotHead_GT.SetRange("Item No.", Rec."Item No.");
                        LotHead_GT.SetRange("Lot Code", Rec."Lot Code");
                    end;
                }
                action("Add New Colours")
                {
                    Caption = 'Add New Colours';
                    ToolTip = 'Add New Colours';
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
#pragma warning disable AL0432                
                actionref("Create &EAN_Promoted"; "Create &EAN")
#pragma warning restore AL0432                               
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by Create &EAN_Promoted. Switch to the new actionref immediately.';
                    ObsoleteTag = '26.3';
                }
                actionref("Create &GTIN_Promoted"; "Create &GTIN")
                {
                }
                actionref("Create &Target Quantity_Promoted"; "Create &Target Quantity")
                {
                    Visible = false;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if (Rec."Item No." <> ItemNo_G) or (Rec."Lot Code" <> LotCode_G) then begin
            ItemNo_G := Rec."Item No.";
            LotCode_G := Rec."Lot Code";
            AllColours_G := false;
            CurrPage.SubForm.Page.CallTempLotMatrix(Rec, false);
        end;
    end;

    var
        LotHead_GT: Record "BET FN Lot Header";
        AllColours_G: Boolean;
        LotCode_G: Code[10];
        ItemNo_G: Code[20];

    local procedure CheckSizeRun(ItemNo_P: Code[20]; SizeRunGroup_P: Code[10]; SizeRun_P: Code[10])
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizeRunMustBeAssignedErr: Label 'Size run must be assigned to item.';
    begin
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

