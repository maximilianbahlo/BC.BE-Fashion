/// <summary>
/// [pmde]
/// Modules:
/// </summary>
report 5407677 "BET FN Whse Shipments Crt Pick"
{

    Caption = 'Whse.-Shipment - Create Pick';
    ProcessingOnly = true;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "Create Pick Parameters" = r,
                      tabledata "Customer" = r,
                      tabledata "Location" = r,
                      tabledata "Warehouse Activity Header" = r,
                      tabledata "Warehouse Employee" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "Warehouse Shipment Line" = r,
                      tabledata "Whse. Item Tracking Line" = r,
                      tabledata "Whse. Worksheet Line" = r;

    dataset
    {
        dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
        {
            dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
            {
                DataItemLink = "No." = field("No.");
                DataItemTableView = sorting("No.", "Line No.");

                trigger OnAfterGetRecord()
                var
                    QtyToPick: Decimal;
                    QtyToPickBase: Decimal;
                begin
                    if Location."Directed Put-away and Pick" then
                        CheckBin(0, 0);

                    WhseWkshLine.Reset();
                    WhseWkshLine.SetCurrentKey(
                      "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");
                    WhseWkshLine.SetRange(
                      "Whse. Document Type", WhseWkshLine."Whse. Document Type"::Shipment);
                    WhseWkshLine.SetRange("Whse. Document No.", "No.");

                    WhseWkshLine.SetRange("Whse. Document Line No.", "Line No.");
                    if not WhseWkshLine.FindFirst() then begin
                        TestField("Qty. per Unit of Measure");
                        CalcFields("Pick Qty. (Base)", "Pick Qty.");
                        QtyToPickBase := "Qty. (Base)" - ("Qty. Picked (Base)" + "Pick Qty. (Base)");
                        QtyToPick := Quantity - ("Qty. Picked" + "Pick Qty.");
                        if QtyToPick > 0 then begin
                            if "Destination Type" = "Destination Type"::Customer then begin
                                TestField("Destination No.");
                                Cust.Get("Destination No.");
                                Cust.CheckBlockedCustOnDocs(Cust, "Source Document", false, false);
                            end;

                            CreatePick.SetWhseShipment(
                              "Warehouse Shipment Line", 1, "Warehouse Shipment Header"."Shipping Agent Code",
                              "Warehouse Shipment Header"."Shipping Agent Service Code", "Warehouse Shipment Header"."Shipment Method Code");
                            if not "Assemble to Order" then begin
                                CreatePick.SetTempWhseItemTrkgLine(
                                  "No.", Database::"Warehouse Shipment Line",
                                  '', 0, "Line No.", "Location Code");
                                CreatePick.CreateTempLine(
                                  "Location Code", "Item No.", "Variant Code", "Unit of Measure Code",
                                  '', "Bin Code", "Qty. per Unit of Measure", QtyToPick, QtyToPickBase);
                            end;
                        end;
                    end else
                        WhseWkshLineFound := true;
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Qty. (Base)", '>0');
                end;
            }
            trigger OnPostDataItem()
            var
                TempWhseItemTrkgLine: Record "Whse. Item Tracking Line" temporary;
                ItemTrackingMgt: Codeunit "Item Tracking Management";
            begin
                CreatePick.ReturnTempItemTrkgLines(TempWhseItemTrkgLine);
                if TempWhseItemTrkgLine.Find('-') then
                    repeat
                        ItemTrackingMgt.CalcWhseItemTrkgLine(TempWhseItemTrkgLine);
                    until TempWhseItemTrkgLine.Next() = 0;
            end;

            trigger OnPreDataItem()
            var
                CreatePickParameters: Record "Create Pick Parameters";
            begin
                //Error('Anzahl WAs: '+Format("Warehouse Shipment Header".Count()));
                CreatePickParameters."Assigned ID" := AssignedIDGlobal;
                CreatePickParameters."Whse. Document" := 1;
                CreatePickParameters."Sorting Method" := SortActivity;
                CreatePickParameters."Whse. Document Type" := 1;
                CreatePickParameters."Max No. of Source Doc." := 0;
                CreatePickParameters."Max No. of Lines" := 0;
                CreatePickParameters."Per Zone" := false;
                CreatePickParameters."Do Not Fill Qty. to Handle" := DoNotFillQtytoHandleGlobal;
                CreatePickParameters."Breakbulk Filter" := BreakbulkFilterGlobal;
                CreatePickParameters."Per Bin" := false;
                CreatePick.SetParameters(CreatePickParameters);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(AssignedID; AssignedIDGlobal)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Assigned User ID';
                        TableRelation = "Warehouse Employee";
                        ToolTip = 'Specifies the ID of the assigned user to perform the pick instruction.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            WhseEmployee: Record "Warehouse Employee";
                            LookupWhseEmployee: Page "Warehouse Employee List";
                        begin
                            WhseEmployee.SetCurrentKey("Location Code");
                            WhseEmployee.SetRange("Location Code", Location.Code);
                            LookupWhseEmployee.LookupMode(true);
                            LookupWhseEmployee.SetTableView(WhseEmployee);
                            if LookupWhseEmployee.RunModal() = Action::LookupOK then begin
                                LookupWhseEmployee.GetRecord(WhseEmployee);
                                AssignedIDGlobal := WhseEmployee."User ID";
                            end;
                        end;

                        trigger OnValidate()
                        var
                            WhseEmployee: Record "Warehouse Employee";
                        begin
                            if AssignedIDGlobal <> '' then
                                WhseEmployee.Get(AssignedIDGlobal, Location.Code);
                        end;
                    }
                    field(SortingMethodForActivityLines; SortActivity)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Sorting Method for Activity Lines';
                        MultiLine = true;
                        ToolTip = 'Specifies the method by which the lines in the instruction will be sorted. The options are by item, document, shelf or bin (if the location uses bins, this functions as the bin code), due date, bin ranking, or action type.';
                    }
                    field(BreakbulkFilter; BreakbulkFilterGlobal)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Set Breakbulk Filter';
                        ToolTip = 'Specifies if you want the program to hide intermediate break-bulk lines when an entire larger unit of measure is converted to a smaller unit of measure and picked completely.';
                    }
                    field(DoNotFillQtytoHandle; DoNotFillQtytoHandleGlobal)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Do Not Fill Qty. to Handle';
                        ToolTip = 'Specifies if you want to manually fill in the Quantity to Handle field on each line.';
                    }
                    field(PrintDoc; PrintDocGlobal)
                    {
                        ApplicationArea = Warehouse;
                        Caption = 'Print Document';
                        ToolTip = 'Specifies if you want the pick document to be printed. Otherwise, you can print it later from the Whse. Pick window.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if Location."Use ADCS" then
                DoNotFillQtytoHandleGlobal := true;
            SortActivity := SortActivity::"Bin Ranking";
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        WhseActivHeader: Record "Warehouse Activity Header";
        TempWhseItemTrkgLine: Record "Whse. Item Tracking Line" temporary;
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        IsHandled: Boolean;
    begin
        CreatePick.CreateWhseDocument(FirstActivityNo, LastActivityNo, true);

        CreatePick.ReturnTempItemTrkgLines(TempWhseItemTrkgLine);
        ItemTrackingMgt.UpdateWhseItemTrkgLines(TempWhseItemTrkgLine);

        WhseActivHeader.SetRange(Type, WhseActivHeader.Type::Pick);
        WhseActivHeader.SetRange("No.", FirstActivityNo, LastActivityNo);
        if WhseActivHeader.Find('-') then begin
            repeat
                if SortActivity <> SortActivity::None then
                    WhseActivHeader.SortWhseDoc();
            until WhseActivHeader.Next() = 0;

            if PrintDocGlobal then begin
                IsHandled := false;
                if not IsHandled then
                    Report.Run(Report::"Picking List", false, false, WhseActivHeader);
            end;
        end else
            if not HideNothingToHandleErr then
                Error(NothingToHandleErr);
    end;

    trigger OnPreReport()
    begin
        Clear(CreatePick);
        EverythingHandled := true;
        SortActivity := SortActivity::"Bin Ranking";
    end;

    var
        Cust: Record Customer;
        Location: Record Location;
        WhseWkshLine: Record "Whse. Worksheet Line";
        CreatePick: Codeunit "Create Pick";
        BreakbulkFilterGlobal: Boolean;
        DoNotFillQtytoHandleGlobal: Boolean;
        EverythingHandled: Boolean;
        HideNothingToHandleErr: Boolean;
        HideValidationDialog: Boolean;
        PrintDocGlobal: Boolean;
        WhseWkshLineFound: Boolean;
        FirstActivityNo: Code[20];
        LastActivityNo: Code[20];
        AssignedIDGlobal: Code[50];
        SortActivity: Enum "Whse. Activity Sorting Method";
        MultipleActivAndWhseShptCreatedMsg: Label '%1 activities no. %2 to %3 have been created.\For Warehouse Shipment lines that have existing Pick Worksheet lines, no %4 lines have been created.%5', Comment = '%1=WhseActivHeader.Type;%2=First Whse. Activity No.;%3=Last Whse. Activity No.;%4=WhseActivHeader.Type;%5=Concatenates ExpiredItemMessageText';
        MultipleActivCreatedMsg: Label '%1 activities no. %2 to %3 have been created.%4', Comment = '%1=WhseActivHeader.Type;%2=First Whse. Activity No.;%3=Last Whse. Activity No.;%4=Concatenates ExpiredItemMessageText';
        NothingToHandleErr: Label 'There is nothing to handle.';
        SingleActivAndWhseShptCreatedMsg: Label '%1 activity no. %2 has been created.\For Warehouse Shipment lines that have existing Pick Worksheet lines, no %3 lines have been created.%4', Comment = '%1=WhseActivHeader.Type;%2=Whse. Activity No.;%3=WhseActivHeader.Type;%4=Concatenates ExpiredItemMessageText';
        SingleActivCreatedMsg: Label '%1 activity no. %2 has been created.%3', Comment = '%1=WhseActivHeader.Type;%2=Whse. Activity No.;%3=Concatenates ExpiredItemMessageText';

    /// <summary>
    /// GetResultMessage.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetResultMessage(): Boolean
    var
        WhseActivHeader: Record "Warehouse Activity Header";
        CannotBeHandledReason: Text;
    begin
        CannotBeHandledReason := CreatePick.GetCannotBeHandledReason();
        if FirstActivityNo = '' then
            exit(false);

        if not HideValidationDialog then begin
            WhseActivHeader.Type := WhseActivHeader.Type::Pick;
            if WhseWkshLineFound then begin
                if FirstActivityNo = LastActivityNo then
                    Message(
                      StrSubstNo(
                        SingleActivAndWhseShptCreatedMsg, Format(WhseActivHeader.Type), FirstActivityNo,
                        Format(WhseActivHeader.Type), CannotBeHandledReason))
                else
                    Message(
                      StrSubstNo(
                        MultipleActivAndWhseShptCreatedMsg, Format(WhseActivHeader.Type), FirstActivityNo, LastActivityNo,
                        Format(WhseActivHeader.Type), CannotBeHandledReason));
            end else
                if FirstActivityNo = LastActivityNo then
                    Message(
                      StrSubstNo(SingleActivCreatedMsg, Format(WhseActivHeader.Type), FirstActivityNo, CannotBeHandledReason))
                else
                    Message(
                      StrSubstNo(MultipleActivCreatedMsg, Format(WhseActivHeader.Type),
                        FirstActivityNo, LastActivityNo, CannotBeHandledReason));
        end;
        exit(EverythingHandled);
    end;

    /// <summary>
    /// SetHideValidationDialog.
    /// </summary>
    /// <param name="NewHideValidationDialog">Boolean.</param>
    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        HideValidationDialog := NewHideValidationDialog;
    end;

    /// <summary>
    /// SetHideNothingToHandleError.
    /// </summary>
    /// <param name="HideNothingToHandleError">Boolean.</param>
    procedure SetHideNothingToHandleError(HideNothingToHandleError: Boolean)
    begin
        HideNothingToHandleErr := HideNothingToHandleError;
    end;

    /// <summary>
    /// Initialize.
    /// </summary>
    /// <param name="AssignedID2">Code[50].</param>
    /// <param name="SortActivity2">Enum "Whse. Activity Sorting Method".</param>
    /// <param name="PrintDoc2">Boolean.</param>
    /// <param name="DoNotFillQtytoHandle2">Boolean.</param>
    /// <param name="BreakbulkFilter2">Boolean.</param>
    procedure Initialize(AssignedID2: Code[50]; SortActivity2: Enum "Whse. Activity Sorting Method"; PrintDoc2: Boolean; DoNotFillQtytoHandle2: Boolean; BreakbulkFilter2: Boolean)
    begin
        AssignedIDGlobal := AssignedID2;
        SortActivity := SortActivity2;
        PrintDocGlobal := PrintDoc2;
        DoNotFillQtytoHandleGlobal := DoNotFillQtytoHandle2;
        BreakbulkFilterGlobal := BreakbulkFilter2;
    end;

    /// <summary>
    /// OnAfterPostReport.
    /// </summary>
    /// <param name="FirstActivityNo_P">VAR Code[20].</param>
    /// <param name="LastActivityNo_P">VAR Code[20].</param>
    procedure OnAfterPostReport(var FirstActivityNo_P: Code[20]; var LastActivityNo_P: Code[20])
    begin
        FirstActivityNo_P := FirstActivityNo;
        LastActivityNo_P := LastActivityNo;
    end;
}

