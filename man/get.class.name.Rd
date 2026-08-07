\name{get.class.name}
\alias{get.class.name}

\title{Get the Name of a Class}

\description{
Retrieve the name of an RHugin class.  If the class has no assigned name, a new
unique name is automatically generated and assigned to the class.
}

\usage{
get.class.name(class)
}

\arguments{
  \item{class}{an RHugin class.}
}

\value{
A character string containing the name of the class.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_get_name}.
}

\seealso{
\code{\link{set.class.name}} to change the name of a class;
\code{\link{class.collection.get.members}} to list all classes in a collection.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
get.class.name(c1)

# Unnamed class  -- a unique name is auto-assigned
c2 <- hugin.class(cc)
get.class.name(c2)
}

\keyword{programming}
