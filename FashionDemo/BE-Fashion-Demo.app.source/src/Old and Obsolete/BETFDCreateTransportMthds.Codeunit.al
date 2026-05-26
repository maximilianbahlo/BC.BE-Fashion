#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594406 "BET FD Create Transport Mthds"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateTransportMethods();
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo transport methods
    /// </summary>
    local procedure CreateTransportMethod(var TransportMethod: Record "Transport Method"; TransportCode: Code[10]; Desc: Text[100])
    begin
        if not TransportMethod.Get(TransportCode) then begin
            TransportMethod.Init();
            TransportMethod.Validate(Code, TransportCode);
            TransportMethod.Validate(Description, Desc);
            TransportMethod.Insert(true);
        end;
    end;

    /// <summary>
    /// Create transport methods
    /// </summary>
    local procedure CreateTransportMethods()
    var
        TransportMethod: Record "Transport Method";
    begin
        CreateTransportMethod(TransportMethod, '1', 'Sea');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '2', 'Rail');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '3', 'Truck');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '4', 'Air');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '5', 'SeaAir');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '6', 'Postal');
        Clear(TransportMethod);
        CreateTransportMethod(TransportMethod, '7', 'Other');
    end;
}