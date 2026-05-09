abstract class DetailEvent{
}
class FetchDetailEvent extends DetailEvent{
  final int id;
  FetchDetailEvent({required this.id});
}