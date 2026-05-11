#include "model.h"

Model::Model(QObject* parent) : QAbstractListModel{parent} {
  m_list = {{"Feline", {"Tigress", "Waai Fuu"}},
            {"Fox", {"Carmelita", "Diane", "Krystal"}},
            {"Goat", {"Sybil", "Toriel"}}};
}

int Model::rowCount(const QModelIndex& parent) const { return m_list.count(); }

QVariant Model::data(const QModelIndex& index, int role) const {
  const auto it = std::next(m_list.begin(), index.row());

  switch (role) {
    case SpeciesRole:
      return it.key();
    case CharactersRole:
      return formatList(it.value());
    default:
      return QVariant();
  }
}

QHash<int, QByteArray> Model::roleNames() const {
  QHash<int, QByteArray> mapping{{Roles::SpeciesRole, "species"},
                                 {Roles::CharactersRole, "characters"}};

  return mapping;
}

bool Model::setData(const QModelIndex& index, const QVariant& value, int role) {
  if (!value.canConvert<QString>() && role != Qt::EditRole) {
    return false;
  }

  auto it = std::next(m_list.begin(), index.row());

  QString unformattedCharacters = value.toString();
  QStringList characters = unformattedCharacters.split(", ");

  m_list[it.key()] = characters;
  emit dataChanged(index, index);

  return true;
}

Qt::ItemFlags Model::flags(const QModelIndex& index) const {
  return QAbstractItemModel::flags(index) | Qt::ItemIsEditable;
}

void Model::addSpecies(const QString& species) {
  int rowIndex = m_list.size() == 0 ? 0 : m_list.size() - 1;

  beginInsertRows(QModelIndex(), rowIndex, rowIndex);
  m_list.insert(species, {});
  endInsertRows();

  emit dataChanged(index(0), index(m_list.size() - 1));
}

void Model::deleteSpecies(const QString& speciesName, const int& rowIndex) {
  beginRemoveRows(QModelIndex(), rowIndex, rowIndex);
  m_list.remove(speciesName);
  endRemoveRows();

  emit dataChanged(index(0), index(m_list.size() - 1));
}

QString Model::formatList(const QStringList& list) {
  QString result;

  for (const QString& character : list) {
    result += character;

    if (list.last() != character) {
      result += ", ";
    }
  }

  return result;
}