#ifndef MODEL_H
#define MODEL_H

#include <QAbstractListModel>
#include <QQmlEngine>

class Model : public QAbstractListModel {
  Q_OBJECT
  QML_ELEMENT

 public:
  explicit Model(QObject* parent = nullptr);

  enum Roles { SpeciesRole = Qt::UserRole, CharactersRole };

  int rowCount(const QModelIndex& parent) const override;
  QVariant data(const QModelIndex& index, int role) const override;
  QHash<int, QByteArray> roleNames() const override;
  bool setData(const QModelIndex& index, const QVariant& value,
               int role) override;
  Qt::ItemFlags flags(const QModelIndex& index) const override;

  Q_INVOKABLE void addSpecies(const QString& species);
  Q_INVOKABLE void deleteSpecies(const QString& speciesName,
                                 const int& rowIndex);

 private:
  QMap<QString, QStringList> m_list;
  static QString formatList(const QStringList& list);
};

#endif  // MODEL_H
