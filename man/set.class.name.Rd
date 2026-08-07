\name{set.class.name}
\alias{set.class.name}

\title{Set the Name of a Class}

\description{
Set (or change) the name of an RHugin class.  The name must be a valid
identifier and must not duplicate the names of other classes in the same
class collection.
}

\usage{
set.class.name(class, name)
}

\arguments{
  \item{class}{an RHugin class.}
  \item{name}{a character string specifying the new name for the class.}
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_set_name}.
}

\seealso{
\code{\link{get.class.name}} to retrieve the name of a class;
\code{\link{hugin.class.collection.get.class.by_name}} to look up a class by name.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc)

# Classes are auto-named on creation; set an explicit name
set.class.name(c1, "myClass")
get.class.name(c1)
}

\keyword{programming}
