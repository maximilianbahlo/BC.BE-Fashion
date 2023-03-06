/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407531 "BET FN Physical Inventory Mgt"
{
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    ApplicationArea = All;
    Caption = 'Phys. Inventory Management';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Physical Inventory Mgt";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Enabled = false;
                Visible = false;
                field("Date Filter"; DateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    begin
                        UpdateRecFilters();
                        GetRecFilters();
                    end;
                }
                field("Location Filter"; LocationFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';

                    trigger OnValidate()
                    begin
                        UpdateRecFilters();
                    end;
                }
                field("Phys. Inventory Type Filter"; PhysInventoryTypeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Type Filter.';
                    Caption = 'Phys. Inventory Type Filter';
                    OptionCaption = 'None,Phys. Inventory,Inventory Adjustment';

                    trigger OnValidate()
                    begin
                        UpdateRecFilters();
                    end;
                }
            }
            repeater(Control5079213)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Control5079211; Rec."Phys. Inventory Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date.';
                }
                field("Phys. Inventory Date Precision"; Rec."Phys. Inventory Date Precision")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date Precision.';
                    Editable = true;
                    Visible = true;
                }
                field("Phys. Inventory Type"; Rec."Phys. Inventory Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Type.';
                }
                field("Qty. Exp."; QtyExpected_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the expected quantity.';
                    BlankZero = true;
                    Caption = 'Qty. Exp.';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field("Qty. Rec."; QtyRecorded_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the recorded quantity.';
                    BlankZero = true;
                    Caption = 'Qty. Recorded';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field(Difference; Difference_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference.';
                    BlankZero = true;
                    Caption = 'Differenz';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
                field("Phys. Inventory Date Confirmed"; Rec."Phys. Inventory Date Confirmed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Phys. Inventory Date is confirmed.';

                    trigger OnValidate()
                    begin
                        Rec.TestField("Journal Created", false);
                    end;
                }
                field("Journal Created"; Rec."Journal Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Journal was created.';
                    Caption = 'Doc. Created';
                    Editable = false;
                }
                field("Not Finish Recording exists"; Rec."Not Finish Recording exists")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if unfinished recordings are existing.';
                }
                field("Phys. Inventory Checked"; Rec."Phys. Inventory Checked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Phys. Inventory is checked.';
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Posted"; Rec."Phys. Inventory Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Phys. Inventory is Posted.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Phys. Inventory Date")
            {
                Caption = 'Phys. Inventory Date';
                action(Archive)
                {
                    ApplicationArea = All;
                    Caption = 'Archive';
                    Tooltip = 'Archive';
                    Image = Archive;
                    RunObject = Page "BET FN Physical Invt D Arch";
                }
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Create Phys. Inventory for confirmed Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Create Phys. Inventory for confirmed Dates';
                    Tooltip = 'Create Phys. Inventory for confirmed Dates';
                    Image = PhysicalInventory;
                    ShortCutKey = 'Ctrl+B';

                    trigger OnAction()
                    var
                        CreateInvtForConfirmedKeyDatesQst: Label 'Do you really want to create the inventories for confirmed key dates?';
                    begin
                        if not Confirm(CreateInvtForConfirmedKeyDatesQst, false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.CreatePhysInventoryOrderFromInvMgtBatch();
                    end;
                }
                action("Calculate Phys. Inventory Rates")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Phys. Inventory Rates';
                    Tooltip = 'Calculate Phys. Inventory Rates';
                    Enabled = false;
                    Image = Recalculate;
                    ShortCutKey = 'F7';
                    Visible = false;

                    trigger OnAction()
                    var
                        PhysInvMgt_LT: Record "BET FN Physical Inventory Mgt";
                    begin
                        Clear(PhysInventoryMgt_GC);
                        PhysInvMgt_LT.Reset();
                        PhysInvMgt_LT.CopyFilters(Rec);
                        if PhysInvMgt_LT.FindSet(true, false) then
                            repeat
                                PhysInventoryMgt_GC.CalcPhysInventoryRate(Rec);
                            until PhysInvMgt_LT.Next() = 0;

                        CurrPage.Update();
                    end;
                }
                action("Create Phys. Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Create Phys. Inventory';
                    Tooltip = 'Create Phys. Inventory';
                    Image = CreateDocument;
                    ShortCutKey = 'Ctrl+I';

                    trigger OnAction()
                    var
                        SetupInvtForBranchQst: Label 'Do you really want to set up inventory for branch %1 on %2?', Comment = '%1 %2';
                    begin
                        if not Confirm(StrSubstNo(SetupInvtForBranchQst, Rec."Location Code", Rec."Phys. Inventory Date"), false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.CreatePhysInventoryOrderFromInvMgt(Rec);
                    end;
                }
                action("Create Phys. Inv. for Transit Location")
                {
                    ApplicationArea = All;
                    Caption = 'Create Phys. Inv. for Transit Location';
                    Tooltip = 'Create Phys. Inv. for Transit Location';
                    Enabled = false;
                    Image = CreateCreditMemo;
                    Visible = false;

                    trigger OnAction()
                    var
                        CreateInvtForTransitLocOfBranchQst: Label 'Do you really want to create the inventory for the transit location of branch %1 at %2?', Comment = '%1 %2';
                    begin
                        if not Confirm(StrSubstNo(CreateInvtForTransitLocOfBranchQst, Rec."Location Code", Rec."Phys. Inventory Date"), false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.CreatePhysInvTransit(Rec);
                    end;
                }
                action("Calc. Phys. Inv. Transit Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Calc. Phys. Inv. Transit Quantity';
                    Tooltip = 'Calc. Phys. Inv. Transit Quantity';
                    Enabled = false;
                    Image = Calculate;
                    Visible = false;

                    trigger OnAction()
                    var
                        RecalculateInvtQtyFromTransitLocQst: Label 'Do you really want to recalculate the inventory quantities from transit storage location %1?', Comment = '%1';
                    begin
                        if Rec."In-Transit" then begin
                            if not Confirm(StrSubstNo(RecalculateInvtQtyFromTransitLocQst, Rec."Location Code"), false) then
                                exit;

                            PhysInventoryMgt_GC.UpdateTransitQuantities(Rec);
                        end;
                    end;
                }
                action("Calculate Phys. Inv. Rate")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Phys. Inv. Rate';
                    Tooltip = 'Calculate Phys. Inv. Rate';
                    Enabled = false;
                    Image = CalculateDepreciation;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.CalcPhysInventoryRate(Rec);
                    end;
                }
                action("Set checked manually")
                {
                    ApplicationArea = All;
                    Caption = 'Set checked manually';
                    Tooltip = 'Set checked manually';
                    Enabled = false;
                    Image = Confirm;
                    Visible = false;

                    trigger OnAction()
                    var
                        SteInventoryManuallyToCheckedQst: Label 'Do you really want to manually set the inventory to checked?';
                    begin
                        if Confirm(SteInventoryManuallyToCheckedQst, false) then begin
                            Rec."POS Data imported" := true;
                            Rec."Phys. Inventory Checked" := true;
                            Rec."POS Data assigned to Journal" := true;
                            Rec.Modify();
                        end;
                    end;
                }
                action("Post Line")
                {
                    ApplicationArea = All;
                    Caption = 'Post Line';
                    Tooltip = 'Post Line';
                    Enabled = false;
                    Image = PostApplication;
                    Visible = false;

                    trigger OnAction()
                    var
                        PostInvtForBranchQst: Label 'Do you really want to post inventory for branch %1 at %2?', Comment = '%1 %2';
                    begin
                        if not Confirm(StrSubstNo(PostInvtForBranchQst, Rec."Location Code", Rec."Phys. Inventory Date"), false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.PostItemJnlByBatch(Rec, false);
                    end;
                }
                action(Action5079223)
                {
                    ApplicationArea = All;
                    Caption = 'Archive';
                    Tooltip = 'Archive';
                    Image = Archive;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Archive';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var

                        ArchiveInvtDateforBranchQst: Label 'Do you really want to archive the inventory date for branch %1 on %2?', Comment = '%1 %2';
                    begin
                        if not Confirm(StrSubstNo(ArchiveInvtDateforBranchQst, Rec."Location Code", Rec."Phys. Inventory Date"), false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.ArchivePhysInventoryDate(Rec);
                    end;
                }
                action(Archive2)
                {
                    ApplicationArea = All;
                    Caption = 'Archive';
                    Tooltip = 'Archive.';
                    Image = Archive;

                    trigger OnAction()
                    var

                        ArchiveInvtDateforBranchQst: Label 'Do you really want to archive the inventory date for branch %1 on %2?', Comment = '%1 %2';
                    begin
                        if not Confirm(StrSubstNo(ArchiveInvtDateforBranchQst, Rec."Location Code", Rec."Phys. Inventory Date"), false) then
                            exit;

                        Clear(PhysInventoryMgt_GC);
                        PhysInventoryMgt_GC.ArchivePhysInventoryDate(Rec);
                    end;
                }
                action("Open Phys. Inventory öffnen")
                {
                    ApplicationArea = All;
                    Caption = 'Open Phys. Inventory Order';
                    Tooltip = 'Open Phys. Inventory Order';
                    Image = OpenWorksheet;
                    ShortCutKey = 'Ctrl+N';

                    trigger OnAction()
                    var
                        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                    begin
                        PhysInventoryMgt_LC.OpenPhysInvtOrder(Rec);
                    end;
                }
                action("Calculace Phys. Inventory Deviances")
                {
                    ApplicationArea = All;
                    Caption = 'Calculace Phys. Inventory Deviances';
                    Tooltip = 'Calculace Phys. Inventory Deviances';
                    Image = CalculateInventory;
                    ShortCutKey = 'Ctrl+D';

                    trigger OnAction()
                    var
                        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                    begin
                        PhysInventoryMgt_LC.CalcInventoryDeviances(Rec);
                    end;
                }
            }
            group(Test)
            {
                Caption = 'Test';
                Image = TestFile;
                Visible = false;
                action("Test Import")
                {
                    ApplicationArea = All;
                    Caption = 'Test Import';
                    Tooltip = 'Test Import';
                    Image = Import;
                    Visible = false;

                    trigger OnAction()
                    begin
                        Rec."POS Data imported" := true;
                        Rec.Modify();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Phys. Inventory for confirmed Dates_Promoted"; "Create Phys. Inventory for confirmed Dates")
                {
                }
                actionref("Create Phys. Inventory_Promoted"; "Create Phys. Inventory")
                {
                }
                actionref("Open Phys. Inventory öffnen_Promoted"; "Open Phys. Inventory öffnen")
                {
                }
                actionref("Calculace Phys. Inventory Deviances_Promoted"; "Calculace Phys. Inventory Deviances")
                {
                }
                actionref("Calculate Phys. Inventory Rates_Promoted"; "Calculate Phys. Inventory Rates")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        //BEDAV OL CZ 05.08.14
        Clear(QtyRecorded_G);
        Clear(QtyExpected_G);
        Clear(Difference_G);
        if Rec."Document No." <> '' then
            if Rec."Journal Created" then begin
                CalcQtyExpected(QtyExpected_G, Rec."Document No.", Rec."Phys. Inventory Posted");
                CalcQtyRecorded(QtyRecorded_G, Rec."Document No.", Rec."Phys. Inventory Posted");
            end;

        Difference_G := QtyRecorded_G - QtyExpected_G;
    end;

    trigger OnAfterGetRecord()
    begin
        //BEDAV OL CZ 05.08.14
        Clear(QtyRecorded_G);
        Clear(QtyExpected_G);
        Clear(Difference_G);
        if Rec."Document No." <> '' then
            if Rec."Journal Created" then begin
                CalcQtyExpected(QtyExpected_G, Rec."Document No.", Rec."Phys. Inventory Posted");
                CalcQtyRecorded(QtyRecorded_G, Rec."Document No.", Rec."Phys. Inventory Posted");
            end;

        Difference_G := QtyRecorded_G - QtyExpected_G;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(Rec.FindFirstAllowedRec(Which));//BEDAV bg LT 04.03.15
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(Rec.FindNextAllowedRec(Steps));//BEDAV bg LT 04.03.15
    end;

    trigger OnOpenPage()
    begin
        GetRecFilters();
        UpdateRecFilters();

        Rec.ErrorIfUserIsNotWhseEmployee();//BEDAV bg LT 04.03.15
    end;

    var
        PhysInventoryMgt_GC: Codeunit "BET FN Physical Inventory Mgt";
        DateFilter_G: Text[30];
        LocationFilter_G: Text[250];
        PhysInventoryTypeFilter_G: Option "None","Phys. Inventory","Inventory Adjustment";
        QtyRecorded_G: Decimal;
        QtyExpected_G: Decimal;
        Difference_G: Decimal;

    procedure UpdateRecFilters()
    begin
        if DateFilter_G <> '' then
            Rec.SetFilter("Phys. Inventory Date", DateFilter_G)
        else
            Rec.SetRange("Phys. Inventory Date");

        if LocationFilter_G <> '' then
            Rec.SetFilter("Location Code", LocationFilter_G)
        else
            Rec.SetRange("Location Code");

        case PhysInventoryTypeFilter_G of
            PhysInventoryTypeFilter_G::None:
                Rec.SetRange("Phys. Inventory Type");
            PhysInventoryTypeFilter_G::"Phys. Inventory":
                Rec.SetRange("Phys. Inventory Type", Rec."Phys. Inventory Type"::"Phys. Inventory");
            PhysInventoryTypeFilter_G::"Inventory Adjustment":
                Rec.SetRange("Phys. Inventory Type", Rec."Phys. Inventory Type"::"Inventory Adjustment");
        end;
        CurrPage.Update(false);
    end;

    procedure GetRecFilters()
    begin
        if Rec.GetFilters() <> '' then begin
            DateFilter_G := Rec.GetFilter("Phys. Inventory Date");
            LocationFilter_G := Rec.GetFilter("Location Code");
        end;
    end;

    procedure CalcQtyRecorded(var QtyRecorded_P: Decimal; DocNo_P: Code[20]; IsPosted_P: Boolean)
    var
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PostedPhysInvtOrderLine_LT: Record "Pstd. Phys. Invt. Order Line";
    begin
        if not IsPosted_P then begin
            PhysInventoryOrderLine_LT.Reset();
            PhysInventoryOrderLine_LT.SetRange("Document No.", DocNo_P);
            if not PhysInventoryOrderLine_LT.IsEmpty() then
                PhysInventoryOrderLine_LT.CalcSums("Qty. Recorded (Base)");
            QtyRecorded_P := PhysInventoryOrderLine_LT."Qty. Recorded (Base)";
        end else begin
            PostedPhysInvtOrderLine_LT.Reset();
            PostedPhysInvtOrderLine_LT.SetRange("Document No.", DocNo_P);
            if not PostedPhysInvtOrderLine_LT.IsEmpty() then
                PostedPhysInvtOrderLine_LT.CalcSums("Qty. Recorded (Base)");
            QtyRecorded_P := PostedPhysInvtOrderLine_LT."Qty. Recorded (Base)";
        end;
    end;

    procedure CalcQtyExpected(var QtyExpected_P: Decimal; DocNo_P: Code[20]; IsPosted_P: Boolean)
    var
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PostedPhysInvtOrderLine_LT: Record "Pstd. Phys. Invt. Order Line";
    begin
        if not IsPosted_P then begin
            PhysInventoryOrderLine_LT.Reset();
            PhysInventoryOrderLine_LT.SetCurrentKey("Qty. Exp. Calculated");
            PhysInventoryOrderLine_LT.SetRange("Qty. Exp. Calculated", true);
            PhysInventoryOrderLine_LT.SetRange("Document No.", DocNo_P);
            if not PhysInventoryOrderLine_LT.IsEmpty() then
                PhysInventoryOrderLine_LT.CalcSums("Qty. Expected (Base)");
            QtyExpected_P := PhysInventoryOrderLine_LT."Qty. Expected (Base)";
        end else begin
            PostedPhysInvtOrderLine_LT.Reset();
            PostedPhysInvtOrderLine_LT.SetRange("Document No.", DocNo_P);
            if not PostedPhysInvtOrderLine_LT.IsEmpty() then
                PostedPhysInvtOrderLine_LT.CalcSums("Qty. Expected (Base)");
            QtyExpected_P := PostedPhysInvtOrderLine_LT."Qty. Expected (Base)";
        end;
    end;
}

