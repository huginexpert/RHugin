\name{add.class.node}
\alias{add.class.node}

\title{Add a Node to an RHugin Class}

\description{
Add a node to an RHugin OOBN class.  This is the class equivalent of
\code{\link{add.node}}.
}

\usage{
add.class.node(class, name,
               category = c("chance", "decision", "utility", "function"),
               kind = c("discrete", "continuous", "other"),
               subtype, states)
}

\arguments{
  \item{class}{an RHugin class.}
  \item{name}{a character string specifying the name of the new node (see
    details).}
  \item{category}{a character string specifying the category of the node.}
  \item{kind}{a character string specifying the kind of the node.}
  \item{subtype}{an optional character string specifying the subtype for a
    discrete chance or decision node.  The possible values are
    \code{"labeled"}, \code{"boolean"}, \code{"numbered"} and
    \code{"interval"}.  This argument has precedence over the class of the
    \code{states} argument (if supplied).  Additionally, when
    \code{subtype = "boolean"} the \code{states} argument does not need to be
    supplied.}
  \item{states}{an optional vector of states for the node.  The subtype of the
    node is inferred from the class of \code{states}: a character vector results
    in a labeled node, a numeric (or integer) vector results in a numbered node,
    and a logical vector results in a boolean node.  Be aware that the states of
    a boolean node are \code{FALSE} and \code{TRUE} in that order regardless of
    the value of \code{states}.}
}

\details{
The name of the node must be a valid identifier in the C programming language.
In particular the name must start with a letter and contain no white space.
Additionally, the words \dQuote{Freq}, \dQuote{Value}, \dQuote{Cost} and
\dQuote{Utility} are reserved and cannot be used as the name of a node.

After creating nodes, use \code{\link{add.edge}} to add directed edges between
them, and \code{\link{set.table}} or \code{\link{set.model}} to specify
parameters.  To designate interface nodes, see \code{\link{set.node.input}} and
\code{\link{set.node.output}}.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_new_node}, \code{h_node_set_name}, and \code{h_node_set_subtype}.
}

\seealso{
  \code{\link{add.node}} to add a node to a domain;
  \code{\link{delete.node}} to remove a node;
  \code{\link{set.states}} to set or change the states of a node;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")

# Add nodes to the class
add.class.node(c1, "A", states = c("a1", "a2", "a3"))
add.class.node(c1, "B", subtype = "boolean")
}

\keyword{programming}
