page 50241 "Eco-Participation Types Card"
{
    PageType = Card;
    SourceTable = "EcoParticipation Types";
    Caption = 'Eco-Participation Type', comment = 'FRA="Fiche type éco-participation"';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
