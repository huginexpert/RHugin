\name{hugin.class.collection.get.class.by_name}
\alias{hugin.class.collection.get.class.by_name}

\title{Retrieve a Class by Name from a Class Collection}

\description{
Retrieve the class with a given name from an RHugin class collection.  Returns
\code{NULL} if no such class exists in the collection.
}

\usage{
hugin.class.collection.get.class.by_name(cc, classname)
}

\arguments{
  \item{cc}{an RHugin class collection.}
  \item{classname}{a character string specifying the name of the class to retrieve.}
}

\value{
An RHugin class belonging to \code{cc}, or \code{NULL} if no class with the
requested name exists in the collection.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_cc_get_class_by_name}.
}

\seealso{
\code{\link{class.collection.get.members}} to list all classes in a collection;
\code{\link{get.class.name}} and \code{\link{set.class.name}} to query or change
a class name.
}

\examples{
cc <- hugin.class.collection()
hugin.class(cc, "myClass")
hugin.class(cc, "anotherClass")

# Retrieve a class by name
c1 <- hugin.class.collection.get.class.by_name(cc, "myClass")
get.class.name(c1)
}

\keyword{programming}
