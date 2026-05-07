/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079296 "BET FN Release Item Request"
{

    TableNo = "BET FN Item Request Header";
    Access = Public;
    Permissions = tabledata "BET FN Item Request Header" = rm,
                      tabledata "BET FN Item Request Line" = rm,
                      tabledata "BET FN Item Request Setup" = r,
                      tabledata "Contact" = rmi;

    var
        BETFNItemRequestHeaderGlobal: Record "BET FN Item Request Header";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        TryFromLocation: Boolean;

    trigger OnRun()
    begin
        BETFNItemRequestHeaderGlobal.Copy(Rec);
        Code();
        Rec := BETFNItemRequestHeaderGlobal;
    end;

    procedure PerformManualCheckAndRelease(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        Codeunit.Run(Codeunit::"BET FN Release Item Request", BETFNItemRequestHeader);
    end;

    local procedure Code()
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCode(BETFNItemRequestHeaderGlobal, IsHandled);
        if IsHandled then
            exit;

        BETFNItemRequestHeaderGlobal.TestField(Status, BETFNItemRequestHeaderGlobal.Status::Open);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeaderGlobal."No.");
        BETFNItemRequestLine.SetFilter("Transfer-from Code", '=%1', '');
        if not BETFNItemRequestLine.IsEmpty() then begin
            // calculate transfer-from location
            if not CheckItemRequestFields(BETFNItemRequestHeaderGlobal, true) then
                exit;
        end else
            // use existing transfer-from location
            if not CheckItemRequestFields(BETFNItemRequestHeaderGlobal, false) then
                exit;

        BETFNItemRequestHeaderGlobal.Status := BETFNItemRequestHeaderGlobal.Status::Released;
        BETFNItemRequestHeaderGlobal.Modify();
    end;

    procedure Reopen(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ReOpenQst: Label 'Do you really want to reopen the item request?';
    begin
        BETFNItemRequestHeader.TestField(Status, BETFNItemRequestHeader.Status::Released);

        if not ConfirmManagement.GetResponse(ReOpenQst, false) then
            exit;

        BETFNItemRequestHeader.Status := BETFNItemRequestHeader.Status::Open;
        BETFNItemRequestHeader.Modify();
        ResetItemRequestLines(BETFNItemRequestHeader);
    end;

    local procedure CheckItemRequestFields(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; CalcFromLocation: Boolean): Boolean
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        Contact: Record Contact;
        CountArray: array[5] of Integer;
        CheckItemRequestMsg: Label 'Check item request';
        CreateCustMsg: Label 'Customer creation';
        HeaderMsg: Label 'Header';
        LinesMsg: Label 'Lines';
        TextArray: array[5] of Text;
    begin
        CountArray[1] := 1;
        CountArray[3] := 2;
        TextArray[1] := HeaderMsg;
        TextArray[2] := LinesMsg;
        TextArray[3] := CreateCustMsg;
        BETFNDialogMgt.OpenDialogMultiLine(3, TextArray, CheckItemRequestMsg);
        BETFNDialogMgt.SetCountArray(3, CountArray);

        BETFNItemRequestHeader.TestField(Status, BETFNItemRequestHeader.Status::Open);
        BETFNItemRequestHeader.TestField("Order Date");
        BETFNItemRequestHeader.TestField("Location Code");

        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Salesperson mandatory" then
            BETFNItemRequestHeader.TestField("Salesperson Code");

        BETFNItemRequestHeader.CalcFields("Line Amount (LCY)");

        if (BETFNItemRequestHeader."Contact No." = '') and (BETFNItemRequestHeader."Is New Contact" = true) then begin
            CheckNewContactFields(BETFNItemRequestHeader);
            CreateContact(BETFNItemRequestHeader, Contact);
            BETFNItemRequestHeader.Validate("Contact No.", Contact."No.");
            BETFNItemRequestHeader.Modify();
            BETFNDialogMgt.UpdateDialogMultiLine(3, 0);
        end else begin
            BETFNItemRequestHeader.TestField("Contact No.");
            BETFNItemRequestHeader.Validate("Contact No.");
        end;

        // Check the lines 
        CheckLines(BETFNItemRequestHeader);
        BETFNDialogMgt.UpdateDialogMultiLine(3, 0);

        // Calculate the transfer location
        if CalcFromLocation then
            if not CalcTransferFromLocations(BETFNItemRequestHeader, not TryFromLocation) then
                exit(false);

        BETFNItemRequestHeader.Modify();

        BETFNDialogMgt.CloseDialog();

        exit(true);
    end;

    /// <summary>
    /// Find a transfer-from location
    /// </summary>
    /// <param name="BETFNItemRequestHeader">Item request header for which a transfer-from location is determined.</param>
    /// <param name="WithError">Specifies whether an error should be raised when no transfer-from location is found.</param>
    /// <returns>True when a transfer-from location was found.</returns>
    local procedure CalcTransferFromLocations(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; WithError: Boolean): Boolean
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        HasError: Boolean;
        LocationCode: Code[10];
        NoAvailabilityErr: Label 'No new transfer-from location code found for item %1 with colour %2, size run %3 and size %4. The item is not available.', Comment = '%1: item, %2: colour, %3: size run, %4: size';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet(true) then
            repeat
                LocationCode := CalcTransferFromLocation(BETFNItemRequestLine);
                BETFNItemRequestLine.Validate("Transfer-from Code", LocationCode);
                BETFNItemRequestLine.Modify();

                if (BETFNItemRequestLine."Transfer-from Code" = '') then
                    if WithError then
                        Error(NoAvailabilityErr, BETFNItemRequestLine."Item No.", BETFNItemRequestLine.Colour, BETFNItemRequestLine."Size Run", BETFNItemRequestLine.Size)
                    else
                        HasError := true;

            until BETFNItemRequestLine.Next() = 0;

        exit(not HasError);
    end;

    local procedure CheckLines(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        NoLinesErr: Label 'There is nothing to release for the document with the number %1.', Comment = '%1: Document no.';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet(true) then begin
            BETFNDialogMgt.UpdateCountArray(2, BETFNItemRequestLine.Count(), true);
            repeat
                BETFNDialogMgt.UpdateDialogMultiLine(2, 0);
                CheckLine(BETFNItemRequestLine);
            until BETFNItemRequestLine.Next() = 0;
        end else
            Error(NoLinesErr, BETFNItemRequestHeader."No.");
    end;

    local procedure CheckLine(BETFNItemRequestLine: Record "BET FN Item Request Line")
    begin
        BETFNItemRequestLine.TestField(Quantity);
        BETFNItemRequestLine.TestField("Item No.");
        BETFNItemRequestLine.TestField("Variant Code");
    end;

    local procedure CheckNewContactFields(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        BETFNItemRequestHeader.TestField("First Name");
        BETFNItemRequestHeader.TestField(Surname);

        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Address mandatory" then
            BETFNItemRequestHeader.TestField(Address);
        if BETFNItemRequestSetup."Post-Code mandatory" then
            BETFNItemRequestHeader.TestField("Post Code");
        if BETFNItemRequestSetup."City mandatory" then
            BETFNItemRequestHeader.TestField(City);
        if BETFNItemRequestSetup."Country/Region mandatory" then
            BETFNItemRequestHeader.TestField("Country/Region Code");
        if BETFNItemRequestSetup."E-Mail mandatory" then
            BETFNItemRequestHeader.TestField("E-Mail");
        if BETFNItemRequestSetup."Phone No. mandatory" then
            BETFNItemRequestHeader.TestField("Phone No.");
    end;

    local procedure ResetItemRequestLines(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                Clear(BETFNItemRequestLine."Expected Receipt Date");
                BETFNItemRequestLine.Modify();
            until BETFNItemRequestLine.Next() = 0;
    end;

    procedure CreateContact(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var Contact: Record Contact)
    var
        Contact2: Record Contact;
    begin
        BETFNItemRequestHeader.TestField("Contact No.", '');

        Contact2.Init();
        Contact2."No." := '';
        Contact2.Insert(true);
        Contact2.Validate(Type, Contact.Type::Person);

        Contact2.Name := BETFNItemRequestHeader.Name;
        Contact2."Name 2" := BETFNItemRequestHeader."Name 2";
        Contact2.Address := BETFNItemRequestHeader.Address;
        Contact2."Address 2" := CopyStr(BETFNItemRequestHeader."Address 2", 1, MaxStrLen(Contact2."Address 2"));
        Contact2."Post Code" := BETFNItemRequestHeader."Post Code";
        Contact2.City := BETFNItemRequestHeader.City;
        Contact2.County := BETFNItemRequestHeader.County;
        Contact2."Country/Region Code" := BETFNItemRequestHeader."Country/Region Code";
        Contact2."Phone No." := BETFNItemRequestHeader."Phone No.";
        Contact2."E-Mail" := BETFNItemRequestHeader."E-Mail";
        Contact2."First Name" := BETFNItemRequestHeader."First Name";
        Contact2."Middle Name" := BETFNItemRequestHeader."Middle Name";
        Contact2.Surname := BETFNItemRequestHeader.Surname;
        Contact2."Salesperson Code" := BETFNItemRequestHeader."Salesperson Code";
        Contact2.Modify(true);
        Contact := Contact2;
    end;

    procedure CalcTransferFromLocation(var BETFNItemRequestLine: Record "BET FN Item Request Line") LocationCode: Code[10]
    var
        BETFNItemRequestLocation: Interface "BET FN Item Request Location";
    begin
        GetHandler(BETFNItemRequestLocation);
        exit(BETFNItemRequestLocation.GetTransferFromCode(BETFNItemRequestLine));
    end;

    local procedure GetHandler(var BETFNItemRequestLocation: Interface "BET FN Item Request Location")
        BETFNItemRequestSetup: Record "BET FN Item Request Setup"
    begin
        BETFNItemRequestSetup.Get();
        BETFNItemRequestLocation := BETFNItemRequestSetup."Tranfer-from Location Calc."::Default;
    end;

    procedure SetTryFromLocation(NewTryFromLocation: Boolean)
    begin
        TryFromLocation := NewTryFromLocation;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCode(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var IsHandled: Boolean)
    begin
    end;
}