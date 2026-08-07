\name{class.collection.get.members}
\alias{class.collection.get.members}

\title{List the Classes in a Class Collection}

\description{
Retrieve the list of classes belonging to an RHugin class collection.  Each
element is an RHugin class object named after the corresponding class.
}

\usage{
class.collection.get.members(cc)
}

\arguments{
  \item{cc}{an RHugin class collection.}
}

\value{
A named list of RHugin class objects belonging to \code{cc}.  If the collection
is empty, a length-zero list is returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_cc_get_members}.
}

\seealso{
\code{\link{get.class.name}} to retrieve the name of an individual class;
\code{\link{hugin.class.collection.get.class.by_name}} to look up a class by name.
}

\examples{
cc <- hugin.class.collection()
hugin.class(cc, "class1")
hugin.class(cc, "class2")

# List all classes in the collection
members <- class.collection.get.members(cc)

# Inspect each member
sapply(names(members), function(nm) get.class.name(members[[nm]]))
}

\keyword{programming}
