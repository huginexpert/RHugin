\name{hugin.class}
\alias{hugin.class}

\title{Create an RHugin Class Object}

\description{
Create a class within a class collection.  Classes serve as reusable templates
of Bayesian network fragments (with their own nodes, edges, parameters, and
optional inputs/outputs) that can be instantiated into other classes or domains.
}

\usage{
hugin.class(cc, name = NULL)
}

\arguments{
  \item{cc}{an RHugin class collection.}
  \item{name}{an optional character string naming the class.  If a name is
    provided it must not duplicate the name of an existing member of \code{cc}.}
}

\details{
Before any nodes, edges, or parameters can be added to a class, a class
collection must exist.  Use \code{\link{hugin.class.collection}} to create one.

A newly created class is empty: it contains no nodes or edges and has no
inputs or outputs declared.  Populate the class using functions such as
\code{\link{add.node}}, \code{\link{add.edge}}, \code{\link{set.table}},
and \code{\link{set.model}}.  Use \code{\link{set.node.input}} and
\code{\link{set.node.output}} to designate interface nodes.

Instances of the class can be created with
\code{\link{hugin.class.instance}}.
}

\value{
An RHugin class belonging to \code{cc}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_cc_new_class}.
}

\seealso{
\code{\link{hugin.class.collection}} to create a class collection;
\code{\link{hugin.class.instance}} to instantiate the class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
}

\keyword{programming}
