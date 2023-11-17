/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232648 "BET FN Process Chain Subpage"
{
    // BEDAV NKD LOS 20.07.12 Create Object
    // BEDAV NKD LOS 24.07.12 Show "Create Check Document","Check Document No." + Aktion Erzeuge / Anzeige Prüfbeleg
    // BEDAV LW 23042013 neues Feld Umsetzung > für Anzeige von Procedure Status
    // BEDAV LW 25042013 neue Funktion "Copy Status Color" zum Laden der Status Bilder

    Caption = 'Lines';
    DataCaptionExpression = ProcessChainLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Model Procedure Line";
    SourceTableView = sorting("Process Chain No.", "Item No.", "Line No.");
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                    StyleExpr = StyleActionDesc_G;
                }
                field("Task Code"; Rec."Task Code")
                {
                    ToolTip = 'Specifies the Task Code.';
                    Editable = false;
                    StyleExpr = StyleActionDesc_G;
                    Visible = false;
                }
                field("Affects Ending Date"; Rec."Affects Ending Date")
                {
                    ToolTip = 'Specifies the affected ending date.';
                    Editable = false;
                }
                field("Calculation Condition"; Rec."Calculation Condition")
                {
                    ToolTip = 'Specifies the Calculation Condition.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Editable = false;
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ToolTip = 'Specifies the Dependency.';
                    Editable = false;
                    Visible = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    StyleExpr = StyleStartDate_G;
                }
                field(Duration; Rec.Duration)
                {
                    ToolTip = 'Specifies the Duration.';
                    Editable = false;
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                    ToolTip = 'Specifies the Confirmed Date.';
                    StyleExpr = StyleConfirmedDate_G;
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                    Editable = false;
                    StyleExpr = StyleDueDate_G;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Editable = true;
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ToolTip = 'Specifies the Sample Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Kind of receiver"; Rec."Kind of receiver")
                {
                    ToolTip = 'Specifies the Kind of receiver.';
                    Editable = false;
                    Visible = false;
                }
                field(Receiver; Rec.Receiver)
                {
                    ToolTip = 'Specifies the Receiver.';
                    Editable = false;
                    Visible = false;
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ToolTip = 'Specifies the Receiver Name.';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Employee Card")
            {
                Caption = 'Employee Card';
                ToolTip = 'Employee Card';
                Image = Employee;
                RunObject = page "Salesperson/Purchaser Card";
                RunPageLink = Code = field(Responsibility);
            }
            action("Create Order")
            {
                Caption = 'Create Order';
                ToolTip = 'Create Order';
                Image = MakeOrder;
                RunObject = page "BET FN Model Procedure Card";
                RunPageLink = "Item No." = field("Item No."),
                              "Line No." = field("Line No.");
                RunPageView = sorting("Item No.", "Line No.");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // Festlegen der Formatierung
        StyleDueDate_G := SetStyleDueDate();
        StyleStartDate_G := SetStyleStartDate();
        StyleActionDesc_G := SetStyleActionDesc();
        StyleConfirmedDate_G := SetStyleConfDate();

        //CopyStatusColor; //  Bedav LW 25042013 Aufruf neue Funktion zum Laden der Status-Bilder
    end;

    var
        ProcessChainLbl: Label 'Process Chain';
        StyleConfirmedDate_G: Text;
        StyleActionDesc_G: Text[30];
        StyleDueDate_G: Text[30];
        StyleStartDate_G: Text[30];

    procedure SetStyleDueDate(): Text
    begin
        // Style von Fälligkeitsdatum
        if (Rec."Manual Due Date" or Rec."Affects Ending Date") then begin
            if (Rec."Due Date" > Rec."Start Date") then
                exit('Unfavorable')
            else
                exit('Favorable');
        end else
            exit('Standard');
    end;

    procedure SetStyleStartDate(): Text
    begin
        // Style von Startdatum
        /*if ("Start Date" < WORKDATE) and (Status = Status::Open) then begin
          if "Manual Start Date" then
            StyleStartDate_G := 'Unfavorable'
          else
            StyleStartDate_G := 'Attention';
        end else begin
          if "Manual Start Date" then
            StyleStartDate_G := 'Strong'
          else
            StyleStartDate_G := 'Standard';
        end; */

        exit('Standard');

    end;

    procedure SetStyleActionDesc(): Text
    begin
        // Style Beschreibung
        /*if ("Manual Start Date" OR "Manual Due Date")  then begin
          if SuccessorExists(Rec) then
            StyleActionDesc_G := 'Strong'
          else
            StyleActionDesc_G := 'StrongAccent';
        end else begin
          if SuccessorExists(Rec) then
            StyleActionDesc_G := 'Standard'
          else
            StyleActionDesc_G := 'StandardAccent';
        end;  */

        if Rec."Manual Start Date" or Rec."Manual Due Date" then
            exit('Strong')
        else
            if Rec.SuccessorExists(Rec) then
                exit('Standard')
            else
                exit('Accent');
        exit('Standard');

    end;

    procedure SetStyleConfDate(): Text
    begin
        if (Rec."Start Date" < xRec."Due Date") then
            exit('Attention')
        else
            exit('Standard');
    end;
}

